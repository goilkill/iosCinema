import UIKit

extension CollectionViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        CollectionManager.shared.collections.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
                    withIdentifier: CollectionCell.reuseID,
                    for: indexPath
        ) as? CollectionCell else { return UITableViewCell() }
        let item = CollectionManager.shared.collections[indexPath.row]
        cell.configure(with: item)
        return cell
    }
}

extension CollectionViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigationController?.pushViewController(
            CollectionDetailsViewController(
                collection: CollectionManager.shared.collections[indexPath.row]
            ),
            animated: true
        )
    }
}

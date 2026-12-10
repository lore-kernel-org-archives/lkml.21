Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796883592;
	b=DVw0ja4ykUZBm5rcYohaSrS3NdiProHsRkMiXCW2rPSDkm1MtilQDaxu87zT2uGxftDb
	 el+QReiaopeZ5gOitLD5Ers+4U19IKrWzfSV5fGvDAve65elIR9gvWbsRTJaH7SGHuEPM
	 mIRE63yiQgOxw/euxzbAlbLB6CnAHTOn9KFEXv0oyI6/JEUexX4qVojmrmqHTUgEWEeWz
	 dok0+gwEGbb1beYED9fDU7SgJXw1erqlrF6Ni25xDMIwNItuae9qpI7xsZSmoxO/KLo/4
	 S7ibjXN15NuEIwcBNiIXX5GZxwnDEqJyOfBl/NIGPb9b9kjAKzjyVPZ22otzXcwyzNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883592;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	b=tHSljHixYADepkl44L4S+rN+GR6KyegMqIHnscya7cJMUCAHiCDXpwbGupFTsFpaNryi
	 DY3DEBJV+6l52ckh9GwakNijz0XR37R9QjSuseKTKZiWR0R3eLpBlH+l7DhZ/R+4zR7Ss
	 MMfjBGhF+O0EBUZmnypqycDRcjb1uPBhSxySLEBu36CYcBdWxPeUEsZsotr+XpbkcJ/3w
	 DzVcBjTtyPD/QtXgauYdCvsAag4wEHYfqtNQIX0Y7zaIfb/1TfMZblUNHSgDO++C5YtcT
	 QPZ4mu2f9WN5ffVb1g8cHmSHNCC1pgXUBbq1xQYZzPT/0OY691yVOcW4YJZtYywbANQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FahoSFMg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A66606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FahoSFMg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796883591;
	b=3JLiuJeiD6M/Cl+FyxxMtdd+misPgSSF3VL4Z4Ri//hWxvsqOAx7C3kfB/0DRXpXuOLr
	 v2x+olaKa3ag7ZqjptWboUq880W8CoFlyrf59on75TjcuT5LfF31HKcM4y5JFsBfeEwOA
	 G4eikHz9PnLElQGcd0D8KnzJvEVa9qSR7yA03kJpzpPwXq3YLaQVaKSZ/y6OMCx+8hshO
	 +tj4sExkq36L2EW5ralCaAMQ1XWl8xFKyv0Grh1Ah67xYzCEo5tFE4smirAYOlNksHBwb
	 9LY3SLYNa/EWyMAahzIdNfJcjVQ2I1e3ODmWCJr6mmU1QnitMKMBMt7WfJAnxadAWvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796883591;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	b=yaPeJPnebbZsE9kCiBacJFS46YDKHjFjMNxJe2y/H6GKAqTX2b4iFC8sPolg3o5YRG1W
	 gHmeCCb5HeyH8NN3DtC1bd2iIYPAX59N1hcMjEJeh+FbL787maZ6ZYWbOWTPUqKN+/l4x
	 KeyoZ6ecHjGtqSob6CNev0EtLoABYuAW4ntBUvtoqoZMyydq9rveSihqwuB4Td985ZcZy
	 TIn8pvikcAPolFVTWY7Ka9LpUfQUuubLrssEH8xLky+X5cdfUyrm6euV1nQk3pznjA1qK
	 DxmQtRhDqf7VGpd5mnwn4FbHAxYu2pnK94WOxf+6/1bTwXxzcCbC8gJhLb3uIUmSfDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 283D61F0092B;
	Thu, 10 Dec 2026 06:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883591;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=FahoSFMgb+NLZz+ZDL1OKzHlC+IkZ4I2V/PXF1Ck3Oa+PFnldsk7rEXRzVN2b5cdz
	 4RQRLosMgSDwb/03NkY2fCW66CPor3jP32qU0mKwYpqkTZCZ/GHKKOPbtwCT1q9rNb
	 22rsnfQ5NvexKuxFmNM3xQWsWCHxB95SaKeeetNIMI430ekuvvcYHdBWsKKdxximlC
	 W91kFWTjt5lSMe/Oi+giANf+yjPHfycKkYND9Nyp4pa6uP0v5qZSRg3JccgL9AX3BS
	 Hew54NFLe8ca66So2nNHJ1Xi2xQ3qzl0mk+3F7sKU8kNwnd6nh97iTPkMvjxxzJ4Tj
	 4meYTiPdLifCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DFA751DED;
	Thu, 10 Dec 2026 06:19:50 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: ISO: set BT_LISTEN under lock in
 iso_listen_{bis,cis}
Date: Thu, 10 Dec 2026 14:19:48 +0800
Message-ID: <20261210061948.499-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796883588; l=5879;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=ut45CXb0uUTVbgGcRvttMhY0AVD0DwWGwda7iI1qv3A=;
 b=fXYjowH4FIvYxxEUNS+scvyhtssvItgUdCfXfSupN/mO9gThrRmJmKH9FWt8InAzoNoU/VXio
 xURHNx8bEL+BtsuvTyhG02sBTLJEo+ywBS8Zye1/jqRRMyvJ0dmtBIK
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

iso_sock_listen() drops sk_lock before calling iso_listen_bis() and only
sets sk->sk_state = BT_LISTEN after iso_listen_bis() has already
released both sk_lock and hdev->lock. This leaves three races:

1. Duplicate BIS listen bypasses -EADDRINUSE: iso_listen_bis() checks
   __iso_get_sock_listen_by_sid() before either socket enters BT_LISTEN.
   Two concurrent listen() calls on separate sockets bound to the same
   (src, dst, bc_sid) both pass the check and create duplicate PA_LINK
   connections and duplicate BT_LISTEN sockets. The same check-then-set
   gap exists in iso_listen_cis(), which drops iso_sk_list.lock before
   setting BT_LISTEN.

2. State resurrection after shutdown() or iso_conn_del(): while sk_lock
   is dropped before/after iso_listen_bis(), a concurrent
   shutdown(SHUT_RDWR) sets SOCK_ZAPPED without disconnecting hcon
   because sk_state is still BT_BOUND, or iso_conn_del() transitions
   sk_state to BT_CLOSED and sets SOCK_ZAPPED. iso_sock_listen() then
   blindly overwrites sk_state = BT_LISTEN, leaving a shut-down or
   closed socket registered as a listener and causing subsequent
   listen() calls for the same address/SID to fail with -EADDRINUSE.

3. Missing hci_conn_drop(hcon) in iso_listen_bis() if iso_chan_add()
   fails after hci_pa_create_sync() took a reference on hcon.

Fix these by checking SOCK_ZAPPED and sk_shutdown, performing the
duplicate listener lookup and BT_LISTEN transition atomically under
iso_sk_list.lock while still holding hdev->lock and sk_lock in
iso_listen_bis() (and under iso_sk_list.lock in iso_listen_cis()), and
dropping hcon if iso_chan_add() fails or a concurrent listener raced.

Fixes: 168e28305b87 ("Bluetooth: iso: Fix circular lock in iso_listen_bis")
Fixes: 555ff78fa719 ("Bluetooth: ISO: Reject concurrent BIS listener setup")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/bluetooth/iso.c | 79 +++++++++++++++++++++++++++++----------------
 1 file changed, 51 insertions(+), 28 deletions(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1f2c6b2df49a 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1484,7 +1484,7 @@ done:
 	return err;
 }
 
-static int iso_listen_bis(struct sock *sk)
+static int iso_listen_bis(struct sock *sk, int backlog)
 {
 	struct iso_conn *conn;
 	struct hci_conn *hcon;
@@ -1502,16 +1502,6 @@ static int iso_listen_bis(struct sock *sk)
 
 	BT_DBG("%pMR -> %pMR (SID 0x%2.2x)", &src, &dst, bc_sid);
 
-	write_lock(&iso_sk_list.lock);
-
-	if (__iso_get_sock_listen_by_sid(&src, &dst, bc_sid))
-		err = -EADDRINUSE;
-
-	write_unlock(&iso_sk_list.lock);
-
-	if (err)
-		return err;
-
 	hdev = hci_get_route(&dst, &src, src_type);
 	if (!hdev)
 		return -EHOSTUNREACH;
@@ -1519,11 +1509,20 @@ static int iso_listen_bis(struct sock *sk)
 	hci_dev_lock(hdev);
 	lock_sock(sk);
 
-	if (sk->sk_state != BT_BOUND || iso_pi(sk)->conn) {
+	if (sk->sk_state != BT_BOUND || iso_pi(sk)->conn ||
+	    sock_flag(sk, SOCK_ZAPPED) || sk->sk_shutdown) {
 		err = -EBADFD;
 		goto unlock;
 	}
 
+	read_lock(&iso_sk_list.lock);
+	if (__iso_get_sock_listen_by_sid(&iso_pi(sk)->src, &iso_pi(sk)->dst,
+					 iso_pi(sk)->bc_sid))
+		err = -EADDRINUSE;
+	read_unlock(&iso_sk_list.lock);
+	if (err)
+		goto unlock;
+
 	/* Fail if the QoS was set for the other type */
 	if (!iso_qos_check_type(&iso_pi(sk)->qos, BT_ISO_QOS_BCAST)) {
 		err = -EINVAL;
@@ -1555,9 +1554,32 @@ static int iso_listen_bis(struct sock *sk)
 	}
 
 	err = iso_chan_add(conn, sk, NULL);
-	iso_conn_put(conn);
-	if (err)
+	if (err) {
+		iso_conn_put(conn);
+		hci_conn_drop(hcon);
 		goto unlock;
+	}
+
+	write_lock(&iso_sk_list.lock);
+	if (__iso_get_sock_listen_by_sid(&iso_pi(sk)->src, &iso_pi(sk)->dst,
+					 iso_pi(sk)->bc_sid)) {
+		write_unlock(&iso_sk_list.lock);
+		iso_conn_lock(conn);
+		conn->sk = NULL;
+		iso_conn_unlock(conn);
+		iso_pi(sk)->conn = NULL;
+		iso_conn_put(conn);
+		iso_conn_put(conn);
+		hci_conn_drop(hcon);
+		err = -EADDRINUSE;
+		goto unlock;
+	}
+	sk->sk_max_ack_backlog = backlog;
+	sk->sk_ack_backlog = 0;
+	sk->sk_state = BT_LISTEN;
+	write_unlock(&iso_sk_list.lock);
+
+	iso_conn_put(conn);
 
 unlock:
 	release_sock(sk);
@@ -1566,7 +1588,7 @@ unlock:
 	return err;
 }
 
-static int iso_listen_cis(struct sock *sk)
+static int iso_listen_cis(struct sock *sk, int backlog)
 {
 	int err = 0;
 
@@ -1578,9 +1600,16 @@ static int iso_listen_cis(struct sock *sk)
 
 	write_lock(&iso_sk_list.lock);
 
-	if (__iso_get_sock_listen_by_addr(&iso_pi(sk)->src, &iso_pi(sk)->dst))
+	if (__iso_get_sock_listen_by_addr(&iso_pi(sk)->src, &iso_pi(sk)->dst)) {
 		err = -EADDRINUSE;
+		goto unlock;
+	}
 
+	sk->sk_max_ack_backlog = backlog;
+	sk->sk_ack_backlog = 0;
+	sk->sk_state = BT_LISTEN;
+
+unlock:
 	write_unlock(&iso_sk_list.lock);
 
 	return err;
@@ -1596,7 +1625,8 @@ static int iso_sock_listen(struct socket *sock, int backlog)
 	sock_hold(sk);
 	lock_sock(sk);
 
-	if (sk->sk_state != BT_BOUND) {
+	if (sk->sk_state != BT_BOUND || sock_flag(sk, SOCK_ZAPPED) ||
+	    sk->sk_shutdown) {
 		err = -EBADFD;
 		goto done;
 	}
@@ -1607,24 +1637,17 @@ static int iso_sock_listen(struct socket *sock, int backlog)
 	}
 
 	if (!bacmp(&iso_pi(sk)->dst, BDADDR_ANY)) {
-		err = iso_listen_cis(sk);
+		err = iso_listen_cis(sk, backlog);
 	} else {
 		/* Drop sock lock to avoid potential
 		 * deadlock with the hdev lock.
 		 */
 		release_sock(sk);
-		err = iso_listen_bis(sk);
-		lock_sock(sk);
+		err = iso_listen_bis(sk, backlog);
+		sock_put(sk);
+		return err;
 	}
 
-	if (err)
-		goto done;
-
-	sk->sk_max_ack_backlog = backlog;
-	sk->sk_ack_backlog = 0;
-
-	sk->sk_state = BT_LISTEN;
-
 done:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.43.0




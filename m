Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282116;
	b=oWzqFi3lVG2/d+GoKfCelBegD9knyMSrE2786F7X2Dm01mfC8r9PqDmoWf3WgA3K8y9W
	 WOjibjd/MYKGy6MRZ4HF+WpHuE4NFgJZj6RQwFVJ876GD6Y2fAWShqgsFAzKWEcm/HE3p
	 cOj9d399HDjwp4o+KWp7lMjWLFphY0299AKKSn98V4FaavyDIQvU4g4EVGu3856sYlrZz
	 MgRcFLYiRQEhcLTI/U3oHeq7POtnyx7mjt/tfhmuW4qlh02apDU0SZYafmnn6b5Qy6mf/
	 dVsZE09F6y473bUdaDUu8Zn4L8WzjZE4cGDqVrwEKnFJPyvw0gTFgggjDccHs8O5AeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
	b=XqY5ShEYU+zXrP3mwhZ7AFBCwa/naNX4XVQXdZx4yDwbAKsdB4vPBsYto0xvGKa0l8Jb
	 MaRLN9B9OKZxHjgQ6BwCsVi8AgIgRLVnfrIgsOcQXfcrVHHlZMFsZ9KVzDzGBmHbLf16b
	 thSFlBD1ksJAP6VpkmogGqSqP2FBP3iKjShLVA//qiU2MHmmbbNymdowYQCQgcgLjPa1l
	 VyeYOYWblmUgZyMlZWDmPJV7MGm9fAr0wPNu6GCbuGHyf8Zjl2Fc4PvvwgSQSoKlDdWN5
	 kJwP1jsRU6AiD4LBwI87pAknjRGs4bdk6jAZMMO7JluaeEPBZaP+4AhEiPCS9n9tIhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C79606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C79606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afea669a82so8404231fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282114; cv=none;
        d=google.com; s=arc-20260327;
        b=da19hYlsy3fsFHqbJ/2DXgGxlWcaXikeHU9bQz6+sGSeabdBh//Qa12v707YomC6UY
         3BV5BVc0CdPub2LQC7gwwxwKcygaSQmQTTfU7HB0iV1n4y4HYDStJxebyfcQGRYtLP7b
         Xo0vJ8XP0dk7IwF+chBFJE6I74UY7D4UnHmOx92m0P15xIJSW+p5Q5CBuHgjrikk5kdh
         mwR1TCIpUYcGJicPrkblVwd12b/oPbv44rC42drvDjQqqmF70iET0kVSFZkSr7lQeO20
         FRo9iLZPzKqygTzdR2YRKywxRj5jTLnB4JoazwTgameOjPrzKYJq8Kbia6vIJK4mpAmu
         Zfqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        fh=2ppHn9buA3kVBdN9ByCFlfVENaD9qvhj+qb5GfHo93s=;
        b=UaBugfxzVl/MJO4vNRFHB9swi5QaIaI5W5yudiafjx7FPlzeyTyvcFGa2YhBLiFxv5
         05M1DQUu/6JhYvxmX+YqVl0nOIjgCa16kFu1y76dYMZEw1Bm1G2KMSFpnTNIV5u83Crs
         xfF9U+Epqm6r2n6EH9VeQdNxuIWeCcTbMxxz81TDwW5I8nwVXEjKJ7/MC8IcyTnsWfDP
         62Z3eNfrxldVtxQtm5xZLVBDDNy/PzoUwfR8sEjQR150djh3BXoDKbnBUOhK+VhR4+i6
         Ekm/faU8oWZq9x8SAmuR9MsfBhzLeoCc/JrHoaAtkCF57F7F7jHs591Vx4wHE2vtUaRr
         qWlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282114; x=1796886914; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=ljDZyKNCl4ALv+R/G1d+rbVz99gOVq87//gn0lkdoxA/tKoKloESdLvyg9OadK7lTB
         Icxx4GeJnSwdnQp+aIpByup5SzIUgAGH6M7qDUEXY6PF0ddKFQF5ml9nQTEQUR/ZMIsG
         FTBY3Jy+Qdyo/1/W6Z54xZm9qq/D9Fr6WeTvNK+jfzrkNlgqJEUiShYLdqmYTGyW1Q43
         Bkf1LHBxy8+fqz6mmRXvgNsMweWdwmKNHEdSHPu1ssCNI5nQIq8L+yN2R+U0HTZKHIWv
         XDXg56Jnh+Ik5VBuWJEe6U/Gn6uvKiaQ3hPSSKXd7x+qxQ1vinjdjFyQrW5o81WWO3Po
         n5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282114; x=1796886914;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=D1zyXiEJ08hKzowcUJEDKJX0xiHfbvcU/oXcYLbJ8fvT9Q7CkR2AYuihH2xMNTcndT
         W7K5bLMUZ54rOiwjNzoLzZ/YYb3HdperzXkCp7MWPkbPMPGH8fXtIRI+V+zLUmyt4tsR
         D8sXof/syr1vBoxB8uNS12DJ5i8cCzSYJaCHaiUZbwyUb4rYJ/IQS5Qd2Gw43vMopZ2O
         AKp1gLkhO+uCYN4vx6UleAaRur22jsmqOKFDg300Bpk/ls+hEVEzcwzGVKeT5BdOKcMM
         T06QD0kK0Yh6IPBO1y09Ed4xcOj/EiP5oTg7rxZWCSPEimjdzKCq8uqN8ggINJuO2sY1
         Oaiw==
X-Forwarded-Encrypted: i=1; AL+hErGdglsiAnhGMGddv1V8x+9fHwbRzy4qUCClkuaqXdQrE0v15VQ6lWQ6LXyzba1L4E+YHBtFYwXcp5/TkH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+C95mjHXQQQrjJViCyGehGAG8N7XD52/wKj0OWXHxuypjK/oUO
	8CqZv3aO16S+Zm+n/v3uBl74O8a4ib3ivN+hqJZhRUCni1kcmNkjWO9xTXPB80DOkHqqy+4cnHA
	7T1Qktjr59aoEGVgkHY4L6LYGcUNYEik=
X-Gm-Gg: AZFdTZdK7Gxcnh5u0pIOQUycCnzpCfVbSjwXvL2xNWt9tPQ+RFNWGBcBmmx1MZdH/Qy
	urv2VTs632l1iS0sqLqUTjjYtwRajqRZVHW3w262v29/hoeGbmWZ5yj7CttFZ/2sVDhP3mK6jsV
	UYxaEEmVhws5quDj8LIrH51ZKtrjcdo2QgtY9nET8FclA5OOBptwCcUYhY2/BkvUHThl/Ofn54E
	QD6PqPZS3SJZD5RfOooEx3OVPY4PgNUKKK5JWnRiyoA/fZ0ijM7O0GeYFvyT3fpQMYKIY4SnrfB
	dh6cMrkweY9lG9tn9v9JyZltlW7jPR2bCwWztBPHCvn0dI/xlr4Z9QjswtOC3rHZDb2NzCMjTYG
	R0dq6Q82RQtsMGVpzQIRsBJooJMN84MS2vCAmpVqXLAyLB8GyYbkNI5M9qSRkm8d9atjeBVEQWw
	9wUDhnNKJfxpxxz3uzo91QIf95pm5eA+hj8z5rPvfR5npuh+hmrU8iAbQu2L0LKiR1c0X9PkzOE
	gIT2YZmY3tYCD3sKgrZVJbv
X-Received: by 2002:a05:651c:54f:b0:3ae:25fc:66ee with SMTP id
 38308e7fff4ca-3ae7fa20a4bmr128479431fa.14.1796282113974; Wed, 02 Dec 2026
 23:15:13 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:13 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:13 -0800
X-Gm-Features: Aa3M54rIbtKtSWuqt6v5qIDW3QtQgMe0nCNo-EEk8aXoaI4Av0vvY_O4g_merRk
Message-ID: <CALa7h7EK5ASt=i65D69S=iaGhvNRbUdt7Pm371eU87dFi9vDaQ@mail.gmail.com>
Subject: [PATCH net] nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit d793458c45df ("nfc: rawsock: cancel tx_work before socket
teardown") set SEND_SHUTDOWN and called cancel_work_sync(&tx_work)
before rawsock_write_queue_purge() in rawsock_release().

However, two races remain on tx_work and sk_write_queue:

1. rawsock_release() sets SEND_SHUTDOWN without holding
   sk_write_queue.lock and purges sk_write_queue only after
   cancel_work_sync().  Meanwhile, rawsock_data_exchange_complete()
   checks !skb_queue_empty(&sk->sk_write_queue) without checking
   SEND_SHUTDOWN and schedules tx_work without holding a socket
   reference.  If an in-flight completion runs between
   cancel_work_sync() and rawsock_write_queue_purge(), it reschedules
   tx_work while rawsock_release() proceeds to drop the final socket
   reference, leaving tx_work queued on a freed sock.

2. rawsock_tx_work() checks SEND_SHUTDOWN without sk_write_queue.lock
   and then passes skb = skb_dequeue(&sk->sk_write_queue) directly to
   skb_get_kcov_handle(skb) without checking for NULL.  If
   rawsock_report_error() or rawsock_release() purges sk_write_queue in
   between, skb is NULL and skb_get_kcov_handle() dereferences NULL.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set.
- In rawsock_tx_work(), check SEND_SHUTDOWN and dequeue skb under
  sk_write_queue.lock, returning cleanly if the queue is empty.
- In rawsock_report_error(), update sk_shutdown and purge
  sk_write_queue under sk_write_queue.lock.

Discovered by static analysis and AI-assisted code review.  Confirmed by
inspecting the window between cancel_work_sync() and
rawsock_write_queue_purge() via ftrace without modifying the kernel;
not triggered standalone without delay injection, and regression-tested
in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) against virtual_ncidev
teardown loops and tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Fixes: 7e8cdc97148c ("nfc: Add KCOV annotations")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/rawsock.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..291f509 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -34,25 +34,25 @@ static void nfc_sock_unlink(struct nfc_sock_list
*l, struct sock *sk)
 	write_unlock(&l->lock);
 }

-static void rawsock_write_queue_purge(struct sock *sk)
+static void __rawsock_write_queue_purge(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);

-	spin_lock_bh(&sk->sk_write_queue.lock);
 	__skb_queue_purge(&sk->sk_write_queue);
 	nfc_rawsock(sk)->tx_work_scheduled = false;
-	spin_unlock_bh(&sk->sk_write_queue.lock);
 }

 static void rawsock_report_error(struct sock *sk, int err)
 {
 	pr_debug("sk=%p err=%d\n", sk, err);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
+	__rawsock_write_queue_purge(sk);
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
 	sk->sk_err = -err;
 	sk_error_report(sk);
-
-	rawsock_write_queue_purge(sk);
 }

 static int rawsock_release(struct socket *sock)
@@ -73,9 +73,11 @@ static int rawsock_release(struct socket *sock)
 		 * before the socket is orphaned to avoid a race where
 		 * rawsock_tx_work runs after the NCI device has been freed.
 		 */
+		spin_lock_bh(&sk->sk_write_queue.lock);
 		sk->sk_shutdown |= SEND_SHUTDOWN;
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
-		rawsock_write_queue_purge(sk);
 	}

 	sock_orphan(sk);
@@ -168,7 +170,8 @@ static void rawsock_data_exchange_complete(void
*context, struct sk_buff *skb,
 		goto error_skb;

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!skb_queue_empty(&sk->sk_write_queue))
+	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+	    !skb_queue_empty(&sk->sk_write_queue))
 		schedule_work(&nfc_rawsock(sk)->tx_work);
 	else
 		nfc_rawsock(sk)->tx_work_scheduled = false;
@@ -195,12 +198,20 @@ static void rawsock_tx_work(struct work_struct *work)

 	pr_debug("sk=%p target_idx=%u\n", sk, target_idx);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	if (sk->sk_shutdown & SEND_SHUTDOWN) {
-		rawsock_write_queue_purge(sk);
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		return;
 	}

-	skb = skb_dequeue(&sk->sk_write_queue);
+	skb = __skb_dequeue(&sk->sk_write_queue);
+	if (!skb) {
+		nfc_rawsock(sk)->tx_work_scheduled = false;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+		return;
+	}
+	spin_unlock_bh(&sk->sk_write_queue.lock);
 	kcov_remote_start_common(skb_get_kcov_handle(skb));

 	sock_hold(sk);
@@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock,
struct msghdr *msg, size_t len)
 	}

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	__skb_queue_tail(&sk->sk_write_queue, skb);
-	if (!nfc_rawsock(sk)->tx_work_scheduled) {
-		schedule_work(&nfc_rawsock(sk)->tx_work);
-		nfc_rawsock(sk)->tx_work_scheduled = true;
+	if (sk->sk_shutdown & SEND_SHUTDOWN) {
+		rc = -EPIPE;
+		kfree_skb(skb);
+	} else {
+		__skb_queue_tail(&sk->sk_write_queue, skb);
+		if (!nfc_rawsock(sk)->tx_work_scheduled) {
+			schedule_work(&nfc_rawsock(sk)->tx_work);
+			nfc_rawsock(sk)->tx_work_scheduled = true;
+		}
 	}
 	spin_unlock_bh(&sk->sk_write_queue.lock);

-	return len;
+	return rc ? : len;
 }

 static int rawsock_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
-- 
2.43.0

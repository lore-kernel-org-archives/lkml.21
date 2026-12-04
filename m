Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363688;
	b=dl8Ae7w2oZ1NCeZwSqtcpyzxXGUp+J06VRDRuekX89rrjej0177M7gGK0K5orFPB9E8b
	 eeFL5Y9Vjx8jbMxVCjijyaWPv3WVMsk7Xqq5+VGGBlRAwvX+z6yob+3MVmb51cPH5FSw9
	 /793ibzPR7BOLrPeXFxzOpG9e8VBDRKs6IEl3KxVXxNP/nrGXETiaM8y+kJXJiMZPGoKN
	 2CbqgN/AR1jZ1+7MFc6GuhVz43BMWmATY3GWHqCZf5aQT53MFA6lIMQ9dPSpxQ3PPg9I8
	 BnNmoCoU84khQuMX0HNqsg/4X9Ue/7rkB5XvFp5vIliy76D3Bm65OOPXIQKbwACxg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
	b=VMd6Li8mBVgIxfT0Px14yWoNvBnQPVjjd17IMy7UvjQtGEe+iJ7dvDh3DcTeobDscBjB
	 B6AxKaZpHUNHBFLvyk2az+sSMZ1nuaODo3t1qgV4vSPth+R2J0zCLYwfmSVotB94llRtx
	 jU3TZENF+J0yo2b21X5ucMVQdqcSkeutdCGv21FCrFHyBwlVv3jsKqa/9L12KZfsFOaR8
	 zemzBfkY1r4HSH2Ye30WoItz9T7NJCd3fu69MOi4PgalrXZAA5Tvjpt/E2/gamCP+/vO7
	 8i8jqCyKgUiMcLJHpssl4Q7lMgBFnFckcEDv1H9j97Qfd8fK7K7MtlgtQHV/2vHYiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0fSFblI;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26849606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26849606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0fSFblI
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so84510eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363687; x=1796968487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
        b=z0fSFblIT/FhxAX7iQvtsdwOlVkZwAboXvpalRK3czTZ9YsvIQm6Tq3w8EQD313GKC
         AqvunWO5ucRZVxYCnEqseq+fZgMsciSVpcv0PWOsy0a/SHQN0WpuS4ExmcRcGNime6bH
         xdaKqxk5XZ/KW1gUIzbTVVElWjhOmLY9YPGnsyBiNypTUzv4Ph9IZSffux9reIw+zgSH
         fs/y4oN0xiNhI/Y+ccW/YW8fL6mk2K4PQget8meIRf26qed69WccdlwtOfsr/xr3ayhp
         +vz3pWgr57W52hYXkyX/pHTA8rMtInErRWZpsdu657LnNwmLfIeKnsp0eZJ61twAMTzU
         smQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363687; x=1796968487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyVZAvVqj0OzGOf+mKkdFVsh9cmdWX4oed0IacasJWs=;
        b=VDcwST1CwoXezT/N4bzrDf40eYm8Bz7uMzXFtn6WDWk3BwBzDA+mE+9dFRX8MPwrE5
         UI6g1VfY2ZoB/9M74tyF2gS5rVNdJfFfc4ysTNY9DkCnNKnVZKEJqNE+d2ZcKa9c/0d6
         QHnr/kaTrTys1MU/MDlKnYhF7zDNOTR4l14qKF16BEX8ZUiG6O66dqwfiUqZXPBkXeFr
         7BeVW41U7EZmCBVCRssEiFEpJV3ACuDqYqtE/IYbvXCs7JBEHwpjJmADWxnIrdLOFS3G
         /7aBQZ6jF7KGDtqiiCHjRC/LpMLa6DcyyfydithwfmqJ37tRyZGp9QlMO96XKfHy4D3A
         QiwQ==
X-Forwarded-Encrypted: i=1; AL+hErGGiIDpkc70rO1zd3eipf9M/f4vFyEPxQHTr3N+thZ4AFEtiaMG+M9tL5CjITHMjb82Yj7oyjJoEBE87Dw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jiJ2+LEODNNNMNYAmmiy6IktpvxJXSPkJHHKZCGtsogRa50ZJ
	63Jz6H3v7Is2ORi8us5uHZ6Ren5/xHdP82c5W54GyIWaLFDFY1BcK+XX
X-Gm-Gg: AZFdTZcM9nt8eqpE24Z0yAcd4hJP9sCVUKeefvfjFmC/uVxdbW7TMNhcyTS+GKBJleJ
	djlSazpFc0FHxG8Qu4LLz9a48E0l3XwPKezS/ZhyTYZKOMZ6iCFQ2xJbrWQNlMG2w1gstkx4Pf9
	vOLdmPcTlqzRReuPZeMF2ljweIAvc4sD+bxwD2h2Z51NXOgcc9woG/IMvhSern3Tx+T3ChYgkIf
	9dWZPG9O5RC7DhqZ4k1l8ntlLJqR9GMYqb9tAyFmPHS6AZhEgl4uRNB1youGI1Wzn3JbdSv7zzv
	IN0Cf5IGEXVx2gED2mzYZNYHKEuL+Zo+vFRN1zq6aMkrVxJEiEClfCg1+OLn1oHMLK7IlGFEBUk
	vDCIc7nxp0I55s2Nj9EFsTlJuSBiF7Z0PsOk4YpicOd0YJC7Vvo971LKCzt6ErudK/dRxUYR4/f
	1J/ltuAfM3x+e88aCrAfnU/WqKJQU6UvfbFExeRz6/4ZQ9Ge6Jc6iLGkkwsq8MZcHfOLO8K/5qx
	z4e//uLMrU13QrB/sqnOB+ZEJFPAhCxNuatx6MBcewaeEGnbXFrKZuYaWenGEkQhQuk1D3ItK3+
	FTbrBOMqKPa6Ke5fzAXFvTpJ8wNv23pLWgsZpBUboy3t8xlotBlKzXkR
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr954801eec.1.1796363686862;
        Thu, 03 Dec 2026 21:54:46 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm4961960eec.11.2026.12.03.21.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:54:46 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com,
	syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] vt: drop console_lock before calling __do_SAK() in vc_SAK()
Date: Fri,  4 Dec 2026 05:54:37 +0000
Message-ID: <20261204055437.1902380-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

vc_SAK() calls __do_SAK() on the console's tty with console_lock held.
__do_SAK() flushes the tty, and tty_buffer_flush() takes the buffer
lock of the tty. flush_to_ldisc() holds that buffer lock while it
passes input to the line discipline, and n_tty calls con_flush_chars(),
which takes console_lock, after each batch of input:

  vc_SAK()                          flush_to_ldisc()
    console_lock()                    mutex_lock(&buf->lock)
    __do_SAK()                        n_tty_receive_buf_common()
      tty_ldisc_flush()                 con_flush_chars()
        tty_buffer_flush()                console_lock()
          mutex_lock(&buf->lock)

So a SAK on a virtual console that is receiving input can deadlock.
syzbot reports this dependency (console_lock -> &buf->lock) as part of
two cycles, one through termios_rwsem and n_tty's receive path, and one
through the serial port mutex.

Take a reference to the tty with tty_port_tty_get() while holding
console_lock, drop console_lock for __do_SAK(), and take it again for
reset_vc(). Commit 8b6312f4dcc1 ("[PATCH] vt: refactor console SAK
processing") held the lock across __do_SAK() so that nothing else
changes the console during SAK. __do_SAK() does not need it: it
flushes the tty and kills its users, and do_SAK_work() calls it
without the console lock for every other tty. The modes that SAK
resets are reset by reset_vc(), which still runs under the lock after
the processes have been signalled, so a change made in between is
undone. The reference is dropped only after the final console_unlock().
Until then it keeps the tty alive and delays con_cleanup(), which drops
the console port's reference, so vt_in_use() stays true and
vt_disallocate() cannot free and reallocate the console before
reset_vc() runs. It also resolves the old FIXME: vc_SAK() used
vc->port.tty without holding a reference.

Fixes: 42fd552e8647 ("fix serial buffer memory leak")
Reported-by: syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=52cf91760dcb1dac6376
Reported-by: syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d84934b4184d7f9a1aed
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v2:
- drop the tty reference after the final console_unlock() instead of
  before console_lock() is taken again. In v1 the put could release
  the last reference while the lock was dropped; con_cleanup() then
  dropped the port reference, and the console could be deallocated
  and allocated again (INIT_WORK() on SAK_work) before reset_vc()
  (Sashiko review)
v1: https://lore.kernel.org/all/20261202181217.4160067-1-zhangjiayi1014@gmail.com/

Tested in QEMU with the syzbot C reproducers of both reports and their
kernel configs. Both trigger rarely here, so the numbers are small:

- tty_buffer_flush report: without the patch 1 of 4 instances
  reported the deadlock; with v1 none of 11, with v2 none of 11.
- n_tty_flush_buffer report, with one tcsetattr() on /dev/ttyS0 added
  to the reproducer (a getty on the serial console does this on the
  syzbot machines; it records the serial half of that cycle): without
  the patch 1 of 5; with v1 none of 9, with v2 none of 10.

No other crash in the runs with v2.

An earlier patch for the second report moved the ldisc flush in
tty_buffer_flush() out of buf->lock:
https://lore.kernel.org/all/20260804140251.8197-1-omermetekaya0@gmail.com/
This patch removes the console_lock -> buf->lock dependency in
vc_SAK() instead.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/vt_ioctl.c |   20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index ecefe4a..ab92b22 100644
--- a/drivers/tty/vt/vt_ioctl.c
+++ b/drivers/tty/vt/vt_ioctl.c
@@ -986,17 +986,25 @@ void vc_SAK(struct work_struct *work)
 	struct vc_data *vc;
 	struct tty_struct *tty;
 
-	guard(console_lock)();
+	console_lock();
 	vc = vc_con->d;
-	if (!vc)
+	if (!vc) {
+		console_unlock();
 		return;
+	}
 
-	/* FIXME: review tty ref counting */
-	tty = vc->port.tty;
+	tty = tty_port_tty_get(&vc->port);
 	/* SAK should also work in all raw modes and reset them properly. */
-	if (tty)
+	if (tty) {
+		console_unlock();
 		__do_SAK(tty);
-	reset_vc(vc);
+		console_lock();
+		vc = vc_con->d;
+	}
+	if (vc)
+		reset_vc(vc);
+	console_unlock();
+	tty_kref_put(tty);
 }
 
 #ifdef CONFIG_COMPAT
-- 
2.53.0


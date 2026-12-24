Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101479;
	b=zso0Iv2jQmTbwQlwrsZYP2LSbyRQ1pefnnGljsB7nEkD8XOOq14VfX3pZrTQrqvfGT0W
	 0qiwVwb/58cBBQSlWuxekNqejHdj/87fSC+s5xvW2nFxlunTyqpFfCLPHD7MfwPQ6JSvZ
	 9nBq8bku3ax6ItwlRbOnwGL1+3B0IwSsz8IjoBtW19OlI3B2MXv2lY4f6BHfsZjkLMtwA
	 pWj34g7U6SEfurzfHxwm6urKzHVJ0HN5Tk9s9lYUfqAf05g9ZF884TenWgKNyGpKXTY1e
	 dVxfwsoC6t501BEeCajiauxLHaXOshCTw+x8JNYFu2+fhZPBH5h+rpn4WO/75gH0RJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
	b=tv3k9KSQ3KCYtGESke2tXtxapWbBWtl+3SfMzv6WFZohJkjADaFuMeCsuhEQbsKMhQZw
	 qO/U9E8wu1Nzvb84P0OhQPu2CAWYgI+LO49INFcVoVK6Pf44JzktHs6am9GjxDGEoy45K
	 U467Hzbs1xFw+O+Fs5uilzSHHzP2B7CLIZud/7Ggq2jsL61vm41uXnNpBmoulU6ssSU5x
	 FFffRI0NNOb/MDKr8ijIydBcQOeEzcSQzu2N1h1gla6TqUbVaqj7tay4tLA5KMm2mH4uK
	 ZKyuIrvSGpXEkv7Jdeze9+9iVn1c1HqC6+kO0s7IVkZj8V3AiiyNoYvvsDmACZCzFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C63606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3bbad9b8468so1029701a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101478; x=1798706278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=nl4rQj04Io5zqkO8Cg87EXawr14p42jFdtmWcRZBYX1kv3bSvJNYe53HKOeaMyfL/M
         vme/ZFhEuCT5hE70QPU6dqIj03+cp2KJtNWNH1etJozStta09V625Gz8hvAu9VV2q2WM
         IA7Ei7XBAuC2HKeAtaSMVNyKmuS4fYylUxplxCXl/f53ZeBahnEde0iR816hKVdsrmcx
         lv+Un+xvT5Ppy5s2lZSZ9/jfyaA94V8waO4gI552Or7KFS9dqSDYNsQICHQkjejSE0IB
         gHFfNhyn3ADNwTaKGUb0QQ9iPpVnQpu1ueEFHFfi/Tfb29VaCsYchgdEy8/4Lh1/XpKS
         uTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101478; x=1798706278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=rbuzfM8sAPHPxPFI7dP6q5do5lvMQ8BfcfcmzmeTRsrVCO3bMFQ25O9haXLpa+2uvv
         luMTrBATVp0afMfdJe9z8Uy9GV2QO7PQgvz9usUW+b6fAUOu4cK8s67qexnQcpbRhYMq
         nkJkBfHfwqyyiQZHSSSIx7MpvyJ4d0N/pTF9a154oeuOcSU6XVxqKqpBBh6lxs1a1hmr
         GtiLmMOLLCMf8ozbBt0CnD7Alx8Tq2C3mZIv0elGYvCoSIzPWgiOhsH5HKMEkb4GF7y0
         mYBObIBRbnNUENlXOIwKXnOY023ek5c1yoB/GG2YXJ43juDd0hcBalmiLRRIuPGpeQTH
         j7UA==
X-Forwarded-Encrypted: i=1; AL+hErFjp/UgR0uCOtqOtBRQqJhL3OHsUPPdR1ANybLlBbgxy9P9AGupTOSw1r4E8UqQ5J1RjWNHZDLyKOLy+8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzBKPYVE7KpNXZrsHK/OWKYvXlf4AtHj3rfWFuWhSui3Rm5icD
	DK8kOufIOOHj/hiId3V+dkrM4AawzoOuF8A6zVYqY3CiZcFynzfITdJn
X-Gm-Gg: AZFdTZfGz5dWVxAGlmnX8TWyEYcK2F3foi28XQx++y2EfgjEk+RyU+E2ZXzRa+GuZRN
	uDl0psDqBqM/DVoOcsWEio1rCl0JuuhOX1Ly8dyJY+KDsWBO19Hdbs9mXD+SKCOoaAF1i8qFv+X
	TXngS24q+onYgP2093fProtcUOExGX7W+HKx8rCswCWAC2P+aCZvnixeir/r9lumhZfc+LpC0I+
	owSyIVeZFFhv0caiHVoS02oKDhbuv72nDQrKMQ4RTq78myIuTASFPm6Co7oD8VBHAGxaZNjGqEK
	+dW/WHL9FA/SpZaVs+MWJP/dp2Yx3vOo0gYhYWLDuo7txuPhKZ7FkIVxpE0cr1hXq3dgVkzXGb3
	XxtkqtoEexXewFJsoqk63KvqcS22x8HVDpww3bFoBqbOTPq41Od0sjOnY0wPb1ACs8ZqNkokW8B
	q8SJ8A2hvKBNdILRX+F5Dq7oWNm62eeOE6AAIFmuCgqyzqdHxDTgtcr3P0xGuaC+d6OY/bccGVY
	GuVK/1GOBsn2vcmDVrRaJZdCeO0uFydpVPpNc0oAnSVW4egDxqGMeOoYGH8twHYZlnCsvOwBmve
	43SaKbAqKAXAEJXo1dkAjbKzR8+FH3WI18PnYGyjMEZfaIPOwF3v8FmYZCw9B0p3OZ5NiER4lHs
	0/QD3/KS4+LT3KLOwiRi8REuYEEFJchWc934Vc59tu3Y9YdQoR/1K2LFi0M0EZvYm2Sp9XzahR9
	Srpm/KuBQRUZAznb1SuSdXXUhwT9A68gHYNHcgFrWR
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr5672402a91.2.1798101478011;
        Thu, 24 Dec 2026 00:37:58 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm17623786a91.4.2026.12.24.00.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:37:57 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v3] fcntl: store the thread group's pid as the file owner
Date: Thu, 24 Dec 2026 08:37:26 +0000
Message-ID: <20261224083726.13969-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,
and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
Signals then go to the whole process, but the owner is still that
thread:

  thread 2 (not the leader)          thread 1 (the leader)
  fcntl(fd, F_SETLEASE, F_RDLCK)
                                     fcntl(fd, F_GETOWN)
                                       returns 0
  pthread_exit()
                                     another process opens the file
                                     for writing: the lease is broken,
                                     no SIGIO

Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
owner task"), f_getown() and f_getown_ex() report the owner only if
pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
task only when the pid is a thread group ID. So F_GETOWN, F_GETOWN_EX
and SIOCGPGRP return 0 for such an owner, which says that no signal
will be sent. But send_sigio() and send_sigurg() look a PIDTYPE_TGID
owner up with PIDTYPE_PID and keep sending signals to the process.
Once that thread exits, send_sigio() finds no task, and the process
gets no more signals from the file although the lease or the dnotify
watch is still in place.

Store the thread group's pid instead. f_setown() replaces the pid of a
thread with the pid of its thread group, and so does f_setown_ex() for
F_OWNER_PID. F_NOTIFY, F_SETLEASE, tty and tun use task_tgid(current).
Commit 019191342fec ("signal: Use PIDTYPE_TGID to clearly store where
file signals will be sent") already noted that task_tgid would be
appropriate here.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
Cc: stable@vger.kernel.org
Suggested-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread now uses the pid of
  its thread group, as F_SETOWN does, instead of failing with -EINVAL
  (Pavel)
- Link to v2: https://lore.kernel.org/r/20261218103344.46366-1-dennylin0707@gmail.com

Changes in v2:
- Store the thread group's pid when the owner is set, instead of changing
  the lookup in F_GETOWN(EX) (Alexander)
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread that is not a thread
  group leader now fails with -EINVAL
- Link to v1: https://lore.kernel.org/r/20261209112917.29044-1-dennylin0707@gmail.com

 drivers/net/tun.c           |  2 +-
 drivers/tty/tty_io.c        |  2 +-
 fs/fcntl.c                  | 24 ++++++++++++++++++++++--
 fs/locks.c                  |  2 +-
 fs/notify/dnotify/dnotify.c |  2 +-
 5 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index b381e5c194f9..94709e42b400 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3625,7 +3625,7 @@ static int tun_chr_fasync(int fd, struct file *file, int on)
 		goto out;
 
 	if (on) {
-		__f_setown(file, task_pid(current), PIDTYPE_TGID, 0);
+		__f_setown(file, task_tgid(current), PIDTYPE_TGID, 0);
 		tfile->flags |= TUN_FASYNC;
 	} else
 		tfile->flags &= ~TUN_FASYNC;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 71db0a15b298..3db4f5d8b19e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2224,7 +2224,7 @@ static int __tty_fasync(int fd, struct file *filp, int on)
 			pid = tty->ctrl.pgrp;
 			type = PIDTYPE_PGID;
 		} else {
-			pid = task_pid(current);
+			pid = task_tgid(current);
 			type = PIDTYPE_TGID;
 		}
 		get_pid(pid);
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d83c3f929bc6..4ee4656a141b 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, enum pid_type type,
 }
 EXPORT_SYMBOL(__f_setown);
 
+/*
+ * F_SETOWN and SIOCSPGRP name a process, but have always accepted the ID of
+ * any of its threads. Use the thread group's pid instead, so that the owner
+ * stays valid for as long as the process lives, and F_GETOWN reports the
+ * process ID.
+ *
+ * Must be called under rcu_read_lock().
+ */
+static struct pid *f_owner_tgid(struct pid *pid)
+{
+	struct task_struct *task = pid_task(pid, PIDTYPE_PID);
+
+	return task ? task_tgid(task) : pid;
+}
+
 int f_setown(struct file *filp, int who, int force)
 {
 	enum pid_type type;
@@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
 		pid = find_vpid(who);
 		if (!pid)
 			ret = -ESRCH;
+		else if (type == PIDTYPE_TGID)
+			pid = f_owner_tgid(pid);
 	}
 
 	if (!ret)
@@ -250,8 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned long arg)
 	pid = find_vpid(owner.pid);
 	if (owner.pid && !pid)
 		ret = -ESRCH;
-	else
-		 __f_setown(filp, pid, type, 1);
+	else if (pid && type == PIDTYPE_TGID)
+		pid = f_owner_tgid(pid);
+
+	if (!ret)
+		__f_setown(filp, pid, type, 1);
 	rcu_read_unlock();
 
 	return ret;
diff --git a/fs/locks.c b/fs/locks.c
index 9968ad600756..b00e4d81a5b6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -592,7 +592,7 @@ lease_setup(struct file_lease *fl, void **priv)
 	if (!fasync_insert_entry(fa->fa_fd, filp, &fl->fl_fasync, fa))
 		*priv = NULL;
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 }
 
 /**
diff --git a/fs/notify/dnotify/dnotify.c b/fs/notify/dnotify/dnotify.c
index 9fb73bafd41d..862960cd0cec 100644
--- a/fs/notify/dnotify/dnotify.c
+++ b/fs/notify/dnotify/dnotify.c
@@ -366,7 +366,7 @@ int fcntl_dirnotify(int fd, struct file *filp, unsigned int arg)
 		goto out;
 	}
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 
 	error = attach_dn(dn, dn_mark, id, fd, filp, mask);
 	/* !error means that we attached the dn to the dn_mark, so don't free it */
-- 
2.43.0


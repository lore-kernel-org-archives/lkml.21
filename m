Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797652885;
	b=wa3avr+5QQxAEGEI8+yAH+F97MSmCI6h6X2BlmgUhEITIJS1Nf9Pev9C0gYQO4GYIepT
	 JLQNRZ5ztQIrFl6I0m5RnhX5Si8gtW9Dw/7dQscTu7mUdnxWuwNx/FyacH6RaldKE5EtB
	 RYwiERZZvjUysZEdM9L7DcbWOQpeyEkywn3apSjUtZ7/0CKst2a6yMLf/30VqX1L7bOJ3
	 WozyD1YByYEqIsJ+3L2SZFcQ1yMMPdVH7samjDMGmCT+9dNiJqmp7DlJE/t+0qyC1IhW5
	 diEhMZih7ki2Vz1b/UQSJA250kO6oXAqL1OMEe6epodiPvlHlAxR3ugzKnm9qUEb6vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
	b=UZ6Hh2zwZfG4GnwzmTr+3oeOHjwJ8lzF2MejHjxsmL0HPcWo8oz+V3862IklShmYCWMg
	 kgnKQxo68qjEdsmyFk7qqwtdbrayddEPHHYozc8naUXnbyF0Lp6axOv1eYyYqVpdOpkNJ
	 Y5jqc62hm5JzshCjwC02pSn/nWkJzvk5fgO9vzDmKtPwOMLT0SdHz3xmTu1ufSsCxJYCN
	 GzdmmkGNCLfJvNuvwogbr7DgNA8kFNhkouXHrao6Wor2bjyltC9WZUHjmTyoMAOsQRQXv
	 MCnCkuTHKM1xQePczC/kdATgSbjISzmQSSpiN1rhKHbET4m3E/Yblw1Rm+onpqfvGKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1DVgZPk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DACF606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DACF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1DVgZPk
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1450764c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797652883; cv=none;
        d=google.com; s=arc-20260327;
        b=N5uOdK7a/4x3ldYIlTPM1eYNU9TjcVW/2G1c6Iw3lSSNG8F6iozXI1dQ936TCQSNI/
         HfPkSffW7A5Ab5jwTs9vzNnx7x95OHgrjbS/fI+YvrjuYwFmIat/pd4nIHgLw4Ndram/
         mR4hore/lS5/9+sOzo6lB4rGMeLrXW3L6oIHx1S7jbRTWsKZ8zsCDNqKokq51+Ly+MOa
         QjFFACavmgA/IH4RORHy77q+QG5nE8aiNxlmWKmjUB+VFUtaqlsHvox7DygALO01u/LB
         ohiDI7Kx5wBulGqH2Iv28ouXdo6KmVggaIht4ierEicyb4ZkwG3q+TJQxvxqgS5gLRt6
         eDzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        fh=3J/NQcQLoj7oV1ewGEmYfxAbqSVve7dfhen6rxDE8D0=;
        b=rjc3eQT6aDvohY9KEQd+kVoaGN6Of3H+VcnEFmRwwnXzZmkKT/b0JOaY0fwmvrsu60
         mZKG9M+uvI1gZnuQJhNppYJDpYOLCQ00NjGgBEgKTTDX6keLTEjhugLvObUX/LK1fO7K
         bg5krCh29in6e8e7YCVFJAOZV7qsVy9Pnnp54MALj1BvZftDLY3A/lbnw2m4rDlmWevF
         KrcvrsyX3nha7Kufa/RTVl0F+K0A1aJBhj+poxCdAtiWz1Iuu1Jspd+CydujrvFUlsKZ
         Sey7OhDk4MBe0K8fk7EIyfOyy/LLnzHeAikXgI2Vwt0BL5cTkDZvKFJb/eWppwMFeGwQ
         k+aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797652883; x=1798257683; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        b=I1DVgZPk2K5Pqp/LXBzaAF/iZf4ya5zNlnlCQtEOKRI3gRtNKeYt6M33TKLknkz015
         1s/pgV2zcf+px+nhvqCDRAW++It83+0431VjejSO2NCLGCY68VJjxUWdTB0/dSLOBSlO
         VvOQJGjKpdb+8Z7GWzGoPlt6Y0dv7gycGVEehoJljq3B8WhlWLRBCo5/gqh1LaLiigee
         2wuBy5ZId2ChUdAgZGHdsvVckTcpINbO0DXMGJGeqpKF/GnIVKymltZ5Z0yb82Cj3mZR
         l+mvA9nwr7exF8zPPdRCrQ4ui1dsh6voweAGAENmDl4X9ABmXSjcVtlSbxJhZMAAk9zz
         qZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797652883; x=1798257683;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4YmnxC+cJvxdy0TN17GDXvRaR3kHasLwKe8LfeGbWvk=;
        b=z5RjdYkvtabtWHM9c9/wVuVn7XZDQfZQNGKdwHR3hYPU1DvW51JdctB1gS+blKOMF2
         /mDBcfGHGo7JtUmi6uSPBoNblS/+Y5tz1kYUortsQkEe0UHcas4CI01qZo8mEQ/5LVT5
         /ZlzQUZEDXEKMflgglfyIp1Yx5Jfjyt3Jsorzy4oT+RooA4ogzyAVbjuCRXfxm9PoHwi
         80DoKRCYBZIfIgQB0FniVbNdp1wh90tKpecaKDQ/xfiQ31H3TGmw9+kpRWXEsCNGHn68
         VPF9Iy6Amrf7wgKgDb7RG/0Fg189PioDNcT0sSMVbfAJ0iQ8nb+pgaG3YReDNj6954Sd
         kimA==
X-Forwarded-Encrypted: i=1; AL+hErGpUe72zcdMfrqbhbzP8DntDZz62C8NiLGT6ZcEzfFiQwvV6em9dn1Fq6anyv9zc1Mg5SNn+TAp8mFLvCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFByIg/bXot9YSebSQaHb+/b7emiRsFGklvfEzCu7G9kp4HRLCi
	eq8y/oRnBt1SAnP1TFn+GWNm1YS6eXImPiSGasLpKhTH3kTGvirO78iz9YQByxzwpib839mJ6of
	GA+n/VqTdKZirZLJR5s3qLbuu86bIoNg=
X-Gm-Gg: AZFdTZe3v5hjv7XjpXHG3oBNRySdQzJfiWbmUKEUlJ+fs7Wvu3kZ6LOLooSCF+X7Xip
	b45Er2q1b/MT5RpB5l5Gs5hifMc1fBr7SyTftO6WPO3wah+pqr3T+tW6wyk4Lb4o7uDu6Ip8iBD
	MeO0iSLeAB/vU1wPLRiUvs9aL6ASCUMfjlwos/p1sS17mKPp5TR6zk8rBu108G3wqup73qFIRUz
	/MsTZ7wa+otQ+Tw+OBa++x07ezeU0Bd4TOo0C4uuyNNie/enb5Xq/vtjX4fxDnxr1l/eO+jUK6R
	aTthv9iLRB8A21gCHSrxqQV062b9XbxCOG6qpZq9WGrexb1apQjVbe1LW723M1tB4ihXaovF1Pj
	exLlKtF7OPzPQL4l/TyJ4CUOAz0NX9YHTIgvIkKd8xBmaHRcr3xVWACkrC0pRRJ1Ipc4RAUpFMM
	7wIiOI
X-Received: by 2002:a05:701b:4188:20b0:1b5:481:ff0f with SMTP id
 a92af1059eb24-1c1506b3203mr968345c88.32.1797652883370; Fri, 18 Dec 2026
 20:01:23 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 20:01:23 -0800
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:01:23 -0800
X-Gm-Features: Aa3M54o0mESAShg6SAlPe1R6nK81a9cG-wDpELKdV1yLY5sbbLMSdWojN8Ba2Uw
Message-ID: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
Subject: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Luke Howard <lukeh@padl.com>
Content-Type: text/plain; charset="UTF-8"

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
This is a repost of patch 16/17 of the July 2026 series:

https://lists.openwall.net/netdev/2026/07/03/134

Rebased onto current net-next; no functional change. Reposted with the
original author's permission.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c
b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;

 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;

@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct
dsa_switch *ds)

 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:

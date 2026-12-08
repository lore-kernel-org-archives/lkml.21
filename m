Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752040;
	b=T9ybsxIFqbj2nMY1zLkM0D/Nx26z/wC4x8tLhtx6AaVAUm/l5AAM0vt4k6570rbzbHND
	 1vIXHonnvoY2hXmD3q1usUa1QuHpGfZYn3WR/XveCI6yINWzcxn6prC3P7zZHPeYoyJiw
	 B6zPs21NPD2iamYXWy32UtV/ad4qeo4KGJzm6+ZNFWkICxJ2KHDljk/3AgdoqZRtYAznZ
	 87HDg4EMuU65OXqvesZgCC+8wWgi76KkyH9hl3EZIRWWxbSk/D+IEi7T9L9ZCrwQkCDFP
	 6N37r4GSdWbnYJ3TL0MBToiRMS4d+Sl3OBtC9Zyxx347GPKrNXnwGAyhBDWj0f/EIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
	b=Zx77y6y5wLHL/63iH30usF1mOS5derDxduaO9OFBrSlMWeuVuThvny9DJpqj8A5pSrkg
	 bHgYFtDdz8uBssRKsp73weqwOpON8fHfknXSynPHzrIK/OuXXIJNvBF/SXiHg1W36KEMl
	 FPbpep6VKemWbInOmaiQEHJw3CjHUMBQ30ZXhnPBB8oizg5mHJ30U6POaaJY2Nhw/DEIk
	 lEMGSSti9xPdTb9NksYu7YlZfO9geaRxLhClviOQ0RTafaVuyb0e75uJk0FPcScGCRfTW
	 LZerKLu+hv4zwalM8DQ9CDQ1YoIo4hOZ5SABRPFgOafL1wLMHnRC0zZ/n925SN8dyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=p6KX6+IJ;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1BD606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1BD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=p6KX6+IJ
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E1C3C3FA7A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796752036;
	bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=p6KX6+IJD9zR/uy4fHMQfJFlOjYla4iwadYZA3V/SPa/2xJB5aumF+MFYe7rqnfni
	 dSDu3pdwfdPsEUhAZ6WHVsLs33cDsaJSBJcbDT9LQ2Z1EH0vm5txdPv/SbtMveN0Of
	 28NMkeD4abXemRUYJEIVmLT0hYyFwoUZj8gyOYXw1EfR8MD0zX4jfTlxz/dOKuL3cL
	 2AmHZyBY6pPWA/wotcrtfR2MHxtIWMeB//LgCZY4GUShU66HH/NDxG7cR529R5RSMq
	 vM+ScUb1Zmy94h2xfq94TKooNx4wGVPgOWesiq/oBUetb2mXHvZXF/hyklCXiAJAOO
	 ApTBI84PoEtBdGNDWNLDhzIEbbwDhxkBBdUKC6aqa2Nl+7B8ZdKC06K92Mbv+EzpIy
	 BtpAxqd4T6qFYNjxNVPxhf+uksCyUA4dpTwrk3XAgxmW8+Kipk/3RFpAu24P1anYWD
	 S0vYKb35hrqDNsHR4gzkj2I2lcrL82moO0DiIuFxzwBT8XKbRqAOi5BiHu7vTra2Ev
	 pbZZd4ShAwXLOaW4vL0zS5PNv4Wc9KNlORHPKYX4XKyQg0F3vpQ2h3b4evwDpNA2Zr
	 VGAiTttpZ0RAD/LtAGpLSIDS/J7D7BxwQTgG4Onlq6zE7FlH1brXraeWYK6ljOfFLX
	 iYktrYl0YxPlFDyNcrZ0QMxU=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so26983675e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:47:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752036; x=1797356836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NeL0K1L4onAXrlYzc+1Sy4x0W3zqPLB3hrpLpLD7V8=;
        b=U/aonpP28nAXZd16xCzN0sM9XlrrgL5oTwZHQ64EvlRVEbqWctoq5hKqN02EX8q94I
         TpBZdXC8QvsvDuA+k0VMLomlRt0ID07NC/2C69pUyQNvhxhpnceTClB3T6XZC6ziPcWq
         qCHHQc/6o+zJYHRQ9njnnHrs1l3J3GCKbC0VusYYTm3MbGmsuHedlrHQBjp63vJ4JS9O
         S9GcNsM+cyjaFKEe2p7vvbQaARoTK5YlHOyyiuTWUgd7/uyD67+50uV9Jaj+Vab2YKXl
         twmqenw4Kx+5rd6bYZen7QiK06sPX3QyMT29OTiKLJEtZh6gu4o3tv6+kT0YoeQqD/t3
         L5dw==
X-Forwarded-Encrypted: i=1; AL+hErECxloqhPANQ6rm3x1dNj+Xbx9DdNQShhH83x8BdBcnK9FM2vThOq/5RlnOdcNrCyz4/m3laImxjFyIjOk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wQuDPROkW59ndMsOB8vmagMi8nQiTtU4QEP1aJxaSRnEwdV3p
	UswTcNLJSSx5L+EdVRSKA4pUo4QN3x4selOhFLbWN+NfhxRC91Lkc33aa877ZMnwLC4Yh3N9k4o
	eLBbFt5o4IBaWOzl1myc1nGkqSiotk2M8yc7wGCHa1ZTbJaAWj5shkIWPhXlkXw/2b7KzZY7jeN
	LKxOmX6Q==
X-Gm-Gg: AZFdTZcXcIhAQJFTO0UK+mbVYjnTAj8SMBkV2MlDSK1lmOpZPSOiDlMEz1yg2feFq1Y
	p8zYHDg+ig3Wc+J6H9zgTeY5MQaOzn4Mbkv+tBER+Ati1Nl1QWGU0bEIziFrBh9Qgz8EjaU42C7
	2tMBvcd3YwIYhgTnVVq5mMObKIlxHad2f/DRmaP4/F8Tjc1JOxbUQ1qOOMpiiHvlR/08EBKnlo6
	6qQrcI4Rz/fTNKzUN8XQzwMOeamklfIB6SVBQPIVRRqUKcuvPpNDoZLnxrcsGmbSPImj/G1dlJ0
	KjTCmjhauFv9ARiVR0gapiFv7qiUkdlCJcDTiW5sTaeDVozg5Mw6DnWzudjiR0MfNmjkGfmQZKd
	rrtDO6b74jKOQupvcs0x871z5KwhoM1bYuxl6BMsIkLdOQ6pCtAMxUbb+uJZdOEt6NW3WqSgMb1
	Vz1Nfmz/t80T0P8kUErU+EcWoZCZaj2xMObhUV3WI+GvA=
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr1274905e9.22.1796752036541;
        Tue, 08 Dec 2026 09:47:16 -0800 (PST)
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr1274565e9.22.1796752036226;
        Tue, 08 Dec 2026 09:47:16 -0800 (PST)
Received: from localhost (cos2-04-b2-v4wan-171603-cust203.vm10.cable.virginm.net. [81.105.59.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed62663sm518235e9.3.2026.12.08.09.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:47:15 -0800 (PST)
From: George Vernon <george.vernon@canonical.com>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: George Vernon <george.vernon@canonical.com>,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	contact@gvernon.com,
	stable@vger.kernel.org
Subject: [PATCH] NFSv4: Apply attributes before installing a directory delegation
Date: Tue,  8 Dec 2026 17:46:47 +0000
Message-ID: <20261208174649.207365-1-george.vernon@canonical.com>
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

_nfs4_proc_getattr() installs a directory delegation immediately, before
its caller sees the attributes returned by the server for that
directory, which may have changed.

nfs_update_inode() then sees have_delegation is true, and doesn't enter
the logical branch for a non-matching cached change attribute [1], which
would otherwise invalidate cache data and revalidate the directory's
dentries. This is correct for changes made by the client while the
delegation is held, but wrong for changes made before the delegation was
granted.

In the case that the server reply which granted the delegation to a
client also has a non-matching change attribute (such as after the
creation of a new file by another client), then any existing negative
dentry for that file is not invalidated and wrongly persists, causing
lookups on that file to fail.

Apply attributes with nfs_refresh_inode() before installing the
delegation, to ensure that attributes and dentries are invalidated by
the normal paths.

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/fs/nfs/inode.c#L2340

Link: https://bugs.launchpad.net/ubuntu/resolute/+source/linux/+bug/2178273
Fixes: 156b09482933 ("NFS: Request a directory delegation on ACCESS, CREATE, and UNLINK")
Cc: stable@vger.kernel.org
Signed-off-by: George Vernon <george.vernon@canonical.com>
---
This is a minimal patch which should backport cleanly to stable 7.3.8.
The cost is that we call nfs_refresh_inode() twice for the same server
reply. Avoiding this would require a larger refactor, which I'm happy to
discuss if it is preferred.

Tested using a reproducer for the steps described in the linked
Launchpad bug. The reproducer spins up three VMs using LXD, each running
a 7.4-rc6 kernel. The bug reproduces with mainline 7.4-rc6, and not with
the patch applied. I will upload this reproducer as an attachment to the
Launchpad bug report.

 fs/nfs/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..83e41fd43bbc 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -4495,6 +4495,10 @@ static int _nfs4_proc_getattr(struct nfs_server *server, struct nfs_fh *fhandle,
 		case 0:
 			if (gdd_res.status != GDD4_OK)
 				break;
+			/* Attributes must be applied before the delegation is installed */
+			status = nfs_refresh_inode(inode, fattr);
+			if (status)
+				break;
 			nfs_inode_set_delegation(inode, current_cred(),
 						 FMODE_READ, &gdd_res.deleg, 0,
 						 NFS4_OPEN_DELEGATE_READ);
-- 
2.53.0


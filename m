Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526827;
	b=mw91y40G5OLWtnLzDMRZLaYm72S57TNmOET44Xb4c/7QJcKVHjpbfXvFDe5BZiVUUmuP
	 V4uwqY7jmqP1LAFz2toWgcI9bZIyEBUCS5uTLjXRFuDcXt4rASBnYRs2H0jZ62YjQCW42
	 oSVgAkIPwOvfCaZAd+L+j5s3D86mfnWrmOVO4xjtnfYDlq2DWbGoJ0BONYG2JODxJ53/b
	 9zym5wNn2MHaif0ketbz+YkoPAkziP+5YiT1bXYj1P5isfkQipHb0qn8JuObgiwQtg+xv
	 k2XTs+IggpbIpq9ta988/wB5BUqp57jafSZI313RSOVNrvuNTLJWuVirMRnvg95Sq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
	b=BYkaUKEtXy4+TWW02cfVWw58YW90IloyDOoj+NiaS1TOsfdM8D73JS+StW/XRab7Shly
	 Jo5V6IHwq2eWTEBXaFoeXN6ppxzzrthDJtvGsjNp9bAH0OT61xGdRH6N1wMj77LT/JuhJ
	 a3QzZMrq2JeD5KIoOaqmMPGxTOYdVdfCiD4WSl63sGgucthky14htzHjJZVDpDBluSS73
	 7CIXi3VfWRiIS6J1TUFlStxRN7LBR8nF9yMyuGULApWfhW82kN32cisgZaiCXFDuFb4eu
	 EWwcl0mJ2LVEWN1Tw7PEd9Zlfm/EAx1bTVIGg5EbKFzEIiOD/NTqVGUBIwszZ3g9D/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DEA606A84F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DEA606A84F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bt5K2SDV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so664304f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=bt5K2SDV8OqZUL7Qb5MQPBJ+xOH0aoKiYWLC+/0n7Ae6t3zKBKY+4VYrPhcjBDyZPa
         NSP2DmGN13ApkHG0NGT3ei74RcMEmJXs4AWD/Hjl78FfJ3eXWu+xysm3rLdRmnFq3CqV
         C/zEks+C1pwHA+V2BRH96KyBN/X4SCBwFCLN1n/MGDQFDmL6SGHK/r1EIJ13Xv3PQOMJ
         DG/AktcUfN1lq6h7HWmLwMp9x+/NZtNHy6+9B/daaa4VhVIkkjI2UHrA98dDlTe2xlv3
         DvcRwk/yCT48TpDeybuO1ukN12nrsNvwqfXp0NHWauIadA8jQyDRp/N2H0qF3bbDLVaj
         rnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/R/IhKaG+2VdIwYUpBqLr3hoi3vRKY0jJ60k4EauBU=;
        b=ZMFsNg898+uuZLNJPdMbxRSB1AUZmJICmEsPyqQTWBPmY2ahn8CKhJOfx7dfK06nEE
         8XPUoJkFlNZ62vLR7HFmvI9vwQro3jvQKuKNCZ30wu2ZrzFh/GqPEjL+6ZK95uZtJWOe
         H0xoRJL6dHNCz+VgFkTZZTqd/IoA8y0myzkvdviK8iOPPYKQQUFvWPXRKf2AaYr7CWxm
         PwHewpmpJ7k/FIqJC7hKhv13THOuhl5tJRfpYz+dkxVoABv3JCAdqTEvFDBOkYI2EGCM
         AOvhhsUXBqiOjrCUCukF4Xo444IFOFVdEyxrnZEk24AzyTB9kVnzD5IlMQ5Z4fTpydDI
         SOhQ==
X-Forwarded-Encrypted: i=1; AL+hErFAn6BLmjS9Bmfoa2Z5m9wwwwvQeWVDxblsGrjKsSOEHmxNghriypfl1gGZpEmwybqHPnNJKH3n+uQMpZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnVSMNL29bbnqBrSSJ4D1xY4Y8ONZ42+Xa3qEscbAq0aztbYa4
	KvZobdhB4wgLraJ196l1RnqhpOvNNBB666tlzP6r33xLKMQADSyD033xpeLR5tWyLdV/sXFfRIw
	f1OWbLJ4=
X-Gm-Gg: AZFdTZcQY9Ib6JLa5/x+XhSA6sSeqPetOkehCtT7VB2nCOgPwfm+d4hNocDyWDkygvz
	HT/p+EdsQV/7dTYWYTM0Rei9HCYvuiEB/UcWATbBc43C7xfmJF2zkNVoMTfQkxu8tZlp40Zjhi1
	VpUyPOACDB8LkP3TaxxD5BfSOHna1cqP2jCXkhKGbec0jHQCAvBwfrFtrZsSqYYAHjJ3kvqDHq6
	bXbQ9KVUNI6LEKD6mktIeXQdUR28OMBRxV1EAUqNMWr7vWTXT31FkF5mjLFb1iRwY0z7XzH3+hb
	X23x5pBAI/q/ek85gIKyqDyDzsCxp91T1GEHnCi0QY4POhjH4Wa7LzS3z6VARiOWQsCWRDHvh9l
	6e9lvhvcAdjWTw6jlsXvxSaey81A8lgzc41NHD5U8aqzjImjLunKSV/FkJFcx9zP0+dt6nO+sVf
	eMiCoRQVIBdGp3T79VZDb/lMQMwhkYSlkuzlC/l2H91KxRyaAG73gNk70E24qhdblE7GtcU2yqt
	/mPl7U7TAPcP2V+HXqjJMm0pIXHdtatI1EH33DCwXcWAM6QXfkdoyNBiqCcZpOx15LChByUBMZz
	k2XJoSx57nbpoHssAvHwDhC7tTk3lZy5ZUGF5ISgbAMPJZhR4UIXwg+eS612dPJkVb+ORLodtfS
	XsXYVNLkNmWLEt2Ycc4oJhLQRVRCEhp7/F4uqpxnQOpNmVYW3ICk=
X-Received: by 2002:a05:6000:24c8:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ec1cdfb29emr5517121f8f.25.1797526825926;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 26/43] ceph: don't dereference a cleared snap realm in async creates
Date: Thu, 17 Dec 2026 17:59:38 +0100
Message-ID: <20261217165956.2732454-27-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f81995ed622d..6d0a563b107f 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0


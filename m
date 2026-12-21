Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839566;
	b=28kq8lPtLN5pYsHDTxpdsHt9C4BXWYtszP4hQxH+VG8qQQCmt9ZNUgjWQ/tfmHo27Afy
	 q4N6UEPWnuD1jBSuxNyAJ+ergOvgwGRMCYZXd1oQaIsi86I+VJ8xMj+9PJIM187oJPMBH
	 lVJubSv79eT7/2k3bDxbZD9glPTkP5Ii4xrA2e8gu+YnFbbzFwagXy8lKf7qGqW74Svlx
	 zgYkP6tSU4Eft8P3h7T5KUz8iACHIzUZMTwfOawU6KCzoaaMH7ih+s04OjvHadPcCPdtL
	 toMS3A12Ebhs+5jloZjJ7kPRwn5J8y2UjCbQvgu+kJiLO16PJVzpDtYmUJmFOEuhW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
	b=UuGxHpND2s9lrTwY5G3OkvHSX1cNFpnWqscoFHg7FG/Dunm7ll+xkCYZFEliFrWGd6vI
	 EHndDMmjyREe+g0FPLS3zcWVybGqSFTWlLhfcZCmyrgYbFuVk+nFzhz1lSgMWFsgO2FXJ
	 2w/jUQLHpaRjUtgdjTHgpw8cMRB2qWdYulRlqz9xfqFHqc1/lwajB3N8vuytbqpHbtf85
	 1vr9/WYpQR2QKnZMXPOmaEp34U7xYq4gPmVGkrVqUa7SJFZX4o1IHaake+DSAKBgMCmGv
	 +Axcmyv8f7ACiG7dUYfBK6zCnZtJUsCytMP9eJFjwtEbAEAL9pCJtH2t5DOAwoNC+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="aEA/JA19";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD9B606D36E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD9B606D36E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aEA/JA19
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1479272f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=aEA/JA19PwlTczb9OQ3Y80ZATd6gJ79TFi8V4aOal4RuQYDZuVaIIAGHTfIQnwbKyQ
         zhbVmmoHyg7eZh9Y5zQiPBy/AdIC93XJip0nJ0iRYWxRIuiTnJBxrlJUKhRMGpz6M/63
         kOfA9gLwfdrybDLnNgvGed2iNIxdgYIfRp99JD7jNuGZX2fnN4E0xYREb8CepTXmH1bg
         LejCq/musGnos1D8TVm+d/7V5vqm+I/WmZ1RVvecF9XZ/PcSCMPzOT6+974o64YWupEu
         vBZ/UHj2C6jv0CB5qZ7rigJUSFk6pBCBXCLe0E7DUdi79fA8Ir+zzsBtJdiFFLrQqvrb
         U6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWp3Pu99e53F8VfR+5Y6ULrqlRzSMSwtRl1DxVHdfoo=;
        b=r3NtyrAS0yO8d7SYVMs600czSDRfuKz6KLsI5xOwAW70UKXU35EWFsCILbIIf+4ovR
         O+5DB6UzPILz+h9c85p0wbvFjj9pdPyGpyaIRvUhhOVPFlVAnfPBL2zNetMWNtHSe7vt
         4osXBJ1l5BnHpxGDjRCXgosLC32/CvDUE3knTOVmuM3x6+XFLcAqkAOfOnNDX3Vgw+hR
         aMXtX6F+tMrwwFosWbQ5/dmHOzQJk8+q/no1jAlKx46Jepj0d/RpH38bgWQdPG5Q0bdR
         fncRrm+rXOWT+6r1xRLOt2eJtxD9Z4I8L9VSGZOfAzeKNNrK7zdCh1XHDJ53oy0OkYRp
         VFbQ==
X-Forwarded-Encrypted: i=1; AL+hErHK5MjK9cGJyh4BLYEFvqfHQojMExb+nLfCIhPUJjCKyYn//YvN+JZ5fK2JaPxGL1XKNWwjMPeG7VJsByQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMtdCe5bYQajx7nh2GITGBLlZBOC/GYiyZ0nhqts6JyVxJYMom
	4lCH+N8vh0u+86JCDGJsf4pRkik8ZqR6kEYkkSHwlGYjTGfW55RHinJRHcoOpTGGbJ8=
X-Gm-Gg: AZFdTZdyCO9qfwYebx5GnwSAoXj6zzgrD3fbFPqNwNiVwa8bEpBulluUHlRryeK2lT0
	SWGJvu0d1bi1LMkGuNSrkEV1OOdrcsCsgXoMKFjABnzX2J+LQyBfB6ytKQoPWca7WpM9LgIkRbb
	yT6psNDUUHc6UiVAXmHXUieEr1QKJKwkfLVORZEnlmqcXFc2OK+GPL5PnmBODyP0AKDozNzpT0k
	UMROnE/9+8t5ve0WFYzZPTXYsXcRnvYep6TOsptiOg46wzBb9FAu7dWfqUMrVedKV5ci0WRLuK1
	BRLjCmQn8Y1pLQ9PgoJWvrwYsju/Po2wiUWzC55n72h0B44ZBuy/fG5slHLEb4xuY2pMkFrc87Q
	sXkA3NAEd+5+6BojBAoMSn0GQaus4byl3UTYAteXaw9kyxK5xGPOs4HzP6reUPF6a9HqgyuEN8U
	Vi66k5b23QC7gmmk+WINwvK6b3a9cKoVIRDU+Yio3oC0z2nBqQnge7uYpk+6XxAa1s+J0NI5gB0
	kIIPM827WxHC91m+kSDifqfxX7smRhSRsQbbgx3obFaZxX2pziVoUdtdNIDk4MEp4i3p4LrzUi6
	i5BE7Gw9mXIytUaL/bQEr2xdIm8vm1aWiSPh08JoaajL2dbeKSMvg7hX7FPJNArOD6qvPyr6GqN
	pOiumlBDemBNG4Dip0Mk9UfyhSNDbBqwmRmqmEfkMMYzESKKWeg==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10176964f8f.6.1797839564378;
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 26/64] ceph: don't wait for I_NEW inodes when removing session caps
Date: Mon, 21 Dec 2026 08:51:31 +0100
Message-ID: <20261221075220.308494-27-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 4f6bdb8935a8..39688c5f22a2 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2117,6 +2117,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2133,7 +2134,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839578;
	b=IJdhFjR5DbroJQmRRhkvUvksLxYuyWAvPOQYousHXedy8Hp7PL7kz1NNgZBam3KJ0s20
	 56VdQvpof6n39b/2alKnpKRRYwbKri0xsEoNIdmF0M4XJnVzgwQevs1wL+cqZhb+S/5yL
	 1RG+mgbgzs8rmDhSIF7fJIZs8A+GCohRxzBYtdXZx7jbiJwL68ydSwo1S9wwOGAhzzj62
	 wwaTZPXdCVddlCCXLN74n/pS2I1bFOAspe+94i6RW4w+6X6QjLue0WAWgPtpzg9SzAjr4
	 9mNtoEu764lV3N7vFcDLeyY0AALdVbkVYBGTWP07TX4eC956q1BO0483mlZp907Cf0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
	b=HYbY4+j8HOvlqlqn7lDl6bmWvn4xgrswca38308rRGXyWxGmORQXw12dJPJMpr6KTNiF
	 Qo0qquXUHPnjAPvQ4OqQiPOID1lODxFYv9CYDzCzsrBSrt/OleUBq2YqXTgg2/+dkMvs3
	 uhc1E0KY9tqYHi7VnRCkoB6bUuZkdjsmQAJrc+KQsXELIgoy6EbBq22Nnygrta6Xt+yVD
	 wIe5pvwxJDEbjO9m9UuxyX/IyIrsrooZmQ36iEqXgRBqhLc2iuFxb5L5zueWPgYo8RIZ8
	 gCbC6cKlGZDFznXUSghJu/sHXNgcQX72QJ5eta85AsAD3LaR+F14kbeIc43Nl4EzyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7C96071C29
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7C96071C29
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=F4YxZWY8
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2296376f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839576; x=1798444376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=F4YxZWY8xjza61IMcmIFXywuAPXDPn5qhUe3paVGSsgWhV7Skbd00kwXnPKlZnymeS
         RX/tGYCPadc1TOT1unWdwCoGC7Zjqtsv3fImvPQsjxINWIgi+GEPgSp3EI54EdhVFs10
         bgBlBwxVk86zHZwSIYEcKndJURpWvUGmWSecwvUQlDGw0VPXTCL9Bqpi0igK23d4BRkK
         QOxAdI42ohi3zlcTM8WdSwqsFQp+N09H1xCuxyl+27QgkbUiDNLZPhQ1LomgZPpaXLik
         /D9bBrEPD6XghReNsp1fs6Q5c5ue5bA/FLDkMiL8xb6Ga88i9T5TCkc19smbhERpWUd3
         TSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839576; x=1798444376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMoDwAEs8+Jun0vP+nEEBpZWXtQnaRBorFtBwGRgvQU=;
        b=LtuNQr1W3uHHQ+wFiy0ID/ZliKU3hPJi7Ap6DzObftLGoKhXLmaZE2toSeIbZVZB1S
         GDJIp8f63H1kQ5MjfdggN66wgHRJ5ytRo4G80wXEktg49d7OR13YBMgaLvJaUOuI98vT
         ++wO2Iqp06R2zouxP6gNXHMEpqC7GSIu5XoMrZKrM3gGCI4F0FpqK4YWZuhOWQXMvMpx
         ASfk1tgjgmagWZpM+O3EDqO/kCuM9071BzQiEMTtw/UpPmUm5s6BxcTWC3lSVOWZLNQD
         +6gsB7A3fqI8uzFexEtnNhr9zJoIAocVv/w0AL/B30A/cT2WuiIdNK7dXU8yBufjjNhL
         EW4g==
X-Forwarded-Encrypted: i=1; AL+hErF+SnoQV4owePZsi/yFKoocQiJcCLyxqs+jwXf0NjbsCCTCnzqWOEfwtSIukGYnTDmtRxHXhgRc7jtc1pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY99w/ENiBALjfyR8gct8HPUmI89Hd/FfLbvLCwIX4PDP3pdjZ
	r0RLXFLwlv40ZCKy5tvJkfpdVzzzjnmXFu7yTVFzNvfk7oxGkOaBI4hI8FoQ9Q46a+0=
X-Gm-Gg: AZFdTZch3FsLjD94T9zahqYoTWit3M1TqWdC2ZvEvvtiLHKg8mrrZ3/7rZ+sBJ45AmZ
	NawjQpLuG+yT+ct8+GKxvucl7/bj5HlQ8vrPW4HbZIe+sdaTtvQ8/D+fQfXaHlzeJ2UJ7eRIxSY
	tx/NFryH1eQI7fTd4HsMlWc6svRVrCHNroIRPk0jWQikriFQ7QvENjQbmAcXW9PHKIzET0wjHBz
	HpAw+dIjd6GL8lhoEnOJfE6XcBWmcrf3OXnqSy9RDpI8ucBzwKf040ntUcbKQDtUSN2uvbi9V5q
	qdR7llyIfFQUPmRSVrx3sa8OdL37mvmZJt63KQe3thqM8sSmVI0faW8gdWvX4y2HoUq2vpOVoGW
	ogE6g6Kdjqg1W1Qc8TalF9bdNSQFuWPfgbWmg3mvX/fyv7YtZfg5zusjm/5ylsUSuFRJkZdNXAA
	PpZV+6h0H1zId88fif4YdT2v/kyxOXcYF7OF27NL2UEeqSHqdv6HErzrMuqaqfsgAF8arRAWsy7
	yhvb7BKGkSpqcdecqx37cc/AneEtpWzR0bnifgztN7vhWcUfJFEaRWhoRJCLQmaOjggvRGFtUWx
	bbu5oV71TIkH61kmMIBaz6Y47sVNwtGBruXJePmAdtUOz3dZqU5qB/dyihPpvAsqOzeqt5XIjVh
	ou3xF43cbVuy4e2JPGdEfv5GE/TlAOl0VKgvGBHU6fUgNSsSagg==
X-Received: by 2002:a05:6000:4312:b0:4ee:6f64:b391 with SMTP id ffacd0b85a97d-4eef7b51876mr10170085f8f.53.1797839576133;
        Sun, 20 Dec 2026 23:52:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 43/64] ceph: fail async creates whose session was torn down
Date: Mon, 21 Dec 2026 08:51:48 +0100
Message-ID: <20261221075220.308494-44-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b8d1b1c4d737..6083f730f397 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0


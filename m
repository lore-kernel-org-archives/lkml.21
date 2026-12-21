Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839559;
	b=D9jNTtNZZPPBso3Iuy6iq+2E4WmEqD/b3dWxR1yE6CW/JfVWkrqgVaf0tQDog2D9H7zL
	 bgBL58x/lnCubxq4RAMUeL28uUYc0GwDCLApkAJL6YahNfJqd8chJZDl14FE1OWoSyLzu
	 BPhqtvCg4K4T2KD7XziwXnXccf052FpaTJi5M5f0TmCCLf1PErBH2WiX0IvB2CpDcWmfD
	 GO6GM5cxlqHgvfsk9hcWheUSqGq7loip+22qM+3OuKdAilR6NlQCmig8CwDpoqy514+kC
	 Bb32nW5w3FYr/9ypQ1NUZvfEgdPJ3uPLZeDvpzxDneUhK9KYG1nAE7gw9c4lvF7GFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
	b=NKw3C/RnyGan2YwwnwV85HZpbiXXtfGfYAyOESzizsRUdo0f/Ty/RitSaem6eGvTd0A8
	 jSjtC0wGnaLbBqt4m79nNgNNzDArVhOVG/W236WVzE8jRM8ky8DnoFM8vAC9bGPUCrzVI
	 Q1FyseHe+zBW2G91qT+y+G9tUO/1xNej8rDl0P+YSSBPLB08Ga5r01tKt8Zsy3YNjoblI
	 84buwGIgpUB3VCfJyQOcEVBOE77h1TblySQbkO8JotjABfZxRdcK7rxxVwQ6eco4qNj6e
	 yjBE3yFhni4t8jEeX7YJ2RTxKl86MzONNyiW/gTqiBC+iPo5jygdB2wD6DVE7FcIwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V0nyU/Yd";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF038606AA55
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF038606AA55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V0nyU/Yd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so664942f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839557; x=1798444357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=V0nyU/YdCMVHMwoa5cC1SVZf7MakeL9xvhnN9cZbuQ8JnuT49EVtDSd+4z5jSyv1n1
         dzu1pyIU7dKnWGlhJPd8EIJK6cDuxrBJa1vcLxP/zt9i0EiG+5Oxmt1FJJscH9aAqgZY
         5tqn3MpPoN5gV4dgKbGigu7/qfCIKb5f3d2p94cad1w+sVpx0apGZ/Ms0c4QXHa+yBdR
         VBEuGYtrqYeOzeNwjmGg61T/q8y+iW/BiD+tbWC2hGpGOdM6FTmgDHqpcylhHobG49lW
         kmmT91P4gfdDKgWwoa8b38upuqAerodJAwKZExqF16puWYz9Oxb4XfoIU4eRxs8a8bwL
         puYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839557; x=1798444357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvJi0qI/qk9fksBkaZwXcBrNazU0w4G0cM446P6w/N4=;
        b=fZVqbw/8UoeHP/GLsao6MVypn4cTvIEd/GMOq3Tsu3WyvmRKYCJsNv3l1G6cfpbyHo
         9AjgXV6wpJeB96N4xNy1BDTjbJcEWS9KR+rEZx86DMsgHh9Ok3WHnRFO3twSeYCxELfa
         j/D1dZlKSLuRLKQFW/mhP94cTBtZRe9MquEeGkmGaC88C+lA064lVN83l3ffCt/hmWJQ
         /1Jrp1GRgaswHyUgQrcYOGmV/CT1aypEYkDopQSxTYIMfGxOusZPSIbRCF51Q+0ge6CR
         y08qDn8/GDFVCGjE4M9pH4uXsI1IoKoEutyXylvrFBxYtlHdufLo8a8R9J+ArrQcB8EK
         +LUg==
X-Forwarded-Encrypted: i=1; AL+hErEEei3anUQiNPiiyK/83hqvSF5mdvi81p4G6dqW348kHrlHAsa/VWuJmYnVZYMtnL2SRttGvgLnBVQRq/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNwhqvCmBY0Z9zZVEQS7sqCTP1qm6qLuMHf8puzfHE0VyQEmBP
	jpr+ytzMMDHfQcdGJ/NsFFHQRNbsy2HDhzjRCtJ1Ke3nwZyzOaUGNHDjSdjrvZmQGbQ=
X-Gm-Gg: AZFdTZfbWm9I2xemHwZaSVAMM6lsxtOOPx08OkEYTI+4zCbX8S7UgxU74ci9N7hioKy
	y8cRFlUooiE3Uh5AYpomp12iuMrEil0tyGG/Dd+kVssU4lwsiEXi3VfRALd4KN9K978i3c2LJr3
	i2ZTgPBk3q5vAk5JWAqSvH2lAq1b9Ws2Km0D82BuH1iOV4W2e5PtI/r0rFXKcrssgD8mWz7bkUU
	s3rumnHsBGUzw/G2zlU+zQm9108lNH6NoCJqrruxO3yGSHEJTbPs7Z3zVcD/D3VHuG9vnoJTW2K
	rjAX/5b69ufLvCJKKMdELUlpEBPkXo7qzAtpCb/xMlAlFZ896ixYWAt2y7AgLC0b5gF144ldNQW
	oA0ymTVY3aW0mDJ2zxatKMihS5m0rZPgho5uTv+4Ji7kNZAT5TXPMcbSSnA6nNA/NbYVM1qjA8Z
	jYefIG2rpWXxbMDjbnv43cWXHjBbYQmPxSeyeqiUEb6bQQPShRP/Kz660PIvyXgUMNtVeHwfXUG
	Cl4yhKGzcrhPZTkCvS6NPpeTU2HTjLRHz7AY+RRbjavVHcdOW1GDZNTxE6mMVFXRFNx83JNbIt7
	o7U7QZCETCwhnzxHzI785R7oHp9Ef68ZgXj+VE8sSsy+8ViYUYRqUXo55NX4NFLDEJVCW6SNScT
	l7HFoYVccs3kFBmatYU/1Ptr2zzxh9qDi3YCj/ICqcF3XMbhaQQ==
X-Received: by 2002:a05:6000:491e:b0:4ef:f2c6:e434 with SMTP id ffacd0b85a97d-4eff2c6e720mr612151f8f.11.1797839557161;
        Sun, 20 Dec 2026 23:52:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 16/64] ceph: continue a snapshot name lookup with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:21 +0100
Message-ID: <20261221075220.308494-17-max.kellermann@ionos.com>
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

__get_snap_name() continues listing the snapshots of a directory after
the last name of the previous reply.  It takes that name from the
reply entries, which are decrypted in place for an encrypted
directory, and sends it unchanged.  The MDS can't find a decrypted
name, so the listing starts over, and the snapshot may not be found.

Send the last name as the MDS sent it, which the reply parser saves
since the previous patch.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..bc88dcd9bede 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -533,9 +533,10 @@ static int __get_snap_name(struct dentry *parent, char *name,
 			break;
 
 		BUG_ON(rinfo->dir_nr <= 0);
-		rde = rinfo->dir_entries + (rinfo->dir_nr - 1);
 		next_offset += rinfo->dir_nr;
-		last_name = kstrndup(rde->name, rde->name_len, GFP_KERNEL);
+		/* as sent, before it was decrypted in place */
+		last_name = kstrndup(rinfo->dir_last_name,
+				     rinfo->dir_last_name_len, GFP_KERNEL);
 		if (!last_name) {
 			err = -ENOMEM;
 			goto out;
-- 
2.53.0


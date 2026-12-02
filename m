Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235016;
	b=WYuuexuLAcU6XixH1IMFM8nK/+JsxAtgD/tp6aMsYr/sP/S48mpF/gtagRMJG36YX1FS
	 wx4Ixuh21JyHesWm0PZPi2mM3e0T7ARVJAcnQHO6q8fEqIGP1lZBbuZoTeWXcLvX4YczU
	 MjN2++oySp6XWbocB/eJohSUQPZhlkekKprvB1WpK3J8SyPQpj5S0zB1yHfduTNUJaLru
	 267YU+xjIv8J57ojZG6BRBeyC1iHdmJTg5FwNOOfijpCiHvmYnKpWfbHR3l5BCBksRFoM
	 cwbzjyALA+aTiV67I81ESobo6BE5JFcRAxGZQEbi0TTObS3rYPQHO47JU/NmEB3ReZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
	b=GXDf681a8yjY4X1yk1NuHD1E3gdqvi8mi23EzjG3w4I8Gc6x0dQIYFXxl3ZxcSU1HW2P
	 2/Fl4gVtijFhQDiZ8Y5YhSpyq9Ofcg8uA8tAb8uitYtsr6xFR9tnodzzSXeYl5TYaDt8k
	 j6sanBMjPdxSJ4CD5sKrvzaEB30Gdjm7a7k2dBG+xEb0EEchVLE3kETYzLiiCwCiX+wu+
	 VubUUmMcJYaveZGTcrVWvh//Sb6z5XEwT6jvr3fMYsoW8FPlz1rw7jkTiOzHVyMHxrZLy
	 kv3L0c+CceJ8vXyElw8CPoW5JVyoESTJNLcSMqrdkJYTs1Pavz1hfuxhyaH3SEiXGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1OxrmzE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF74606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1OxrmzE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so107707705e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235015; x=1796839815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
        b=o1OxrmzEZRQxyk3dAZUZ52usq9wXVnTDf3T8RFyfG6KNMLCaBDaTIg1o4P0C1YuOqd
         lpF4CMTE5cSWmx6V4onDxTPWYC0B601tJD3+4CwE/1sGA71+A3+TpF+jGWUZPY8FJz7H
         IEe6PK549aqNv1gO8xHEKWSyu2D0UiWTv/OPEz6HvONskaeDIJIxejVC6lpqU4OG1rkZ
         096KhDpt+7yM8Bv83Z36siIouSgifPmwQNHZwwbcBVFOZujgZFPYW/pSYHw/R9U/5tSJ
         sVARNNmjMiunWLzqKHYXe9axTUgOTvFpTC2ge0opR/X0TSir4WLQqDSG+5tIpLMvxTqo
         oYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235015; x=1796839815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
        b=ZdM1BXinzO6jG94CQ+MShFdW+C1EDSeG5iaI8t+7oTXCwjdnpwMEjue/pxXs1xip3p
         ezfWzFcPgT/4Jmwxw69XzKMDV3tvWdzqU46rv+t3ts25ko9f4RroNRDACo7gbtLES77P
         ylHU08jTQTIUJ1WW5oAkVUOf6/+TrQUOqNBcnQ+xSezlxlYmrIrd26pVekHbvRziUoc9
         RMnnXFFAMr24wHZs+NYr/zCI4uzzKMR3cQF6jeCJJHG/Y+JcPcd+LOQ0IdzRLzYTQV0w
         9r7/Cd2gMIjpsmAlRyFdyiX9Xq/BqQLA5+tjPe4RdmVFrBIM+mfqMR1ESYBsDhCctHLf
         Zttw==
X-Forwarded-Encrypted: i=1; AL+hErEOgey4ZPo0P0pDXxfcrv/ErajnZxaM4jt70jZ7DmNOFColo+6oHu4MGMQ59/TB2NWOo/CNor+lPCOOmrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PqpQJ2qXlV1tpMzRH/34ejswHRzjOCXd6FB/0x7faQu1sc6/H
	FPW5c84/LoGJ5Ou+b+JvPYDAq/cLSWQm2niRAfMrXyhgABTxJ687zoeT
X-Gm-Gg: AZFdTZcoqCTtaVra6RB7io3s/OnsN6wZWmV5fpu9OmirqQqEKne6yM2D1JzyfBNQ3pL
	hMCYpbuhju8rqHTtcGCPz20I+E5C7fRPUpPQwuFpJseBl8BmdzRZJQ5aCwy1pneiKLoNlCcAskB
	e3VeK26VeHrVzn7I1SjPa+TT1Aa6p6J26OWUXJxlPXIdoinZ39qCF17pYd8xkmJxoJoYKAb3gCs
	U6xhr8VL2ztOvrnJ+HrJUCFkze/zH0H2WDp6bpP/iV20LwJ2leKFIG7pooMnZOC3D02mN2mRuNU
	KPrXs+nnCjwGjaUZh9Ddwz02Fe3wPoAOb2CvRWFuH7pleLtUO4d/GrCBUg4EqsZzj0vmw6lKWxG
	UWVoSRgOK0/WoILb0Ct3L2eGwyUix7r/JD/cmcwr9+DxX2oKqgA/e3bfaAY4maIvByAT5QJ2r/g
	z3N7Ou1o7e4dqfjixGePvnS0IbV48zaoy6VeYtEmLqfAbZ4hchcDlNl3WEN/qqNjdESAPF9MOi3
	T0nifyKRcAGMebDX8QSUFNNOKHtsysylQFgHfPueo5it8n9EPrvoAC7rdBi+sS4B9VLvk5ldz2P
	PsBJr1PBAosCgh9yy/2XEuWL9cQZymFOgjlQ
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr805332225e9.27.1796235014764;
        Wed, 02 Dec 2026 10:10:14 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:30f4:3c72:467d:59f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067846esm839701715e9.4.2026.12.02.10.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:10:14 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+52aa59fd5e3cd8a19dd7@syzkaller.appspotmail.com
Cc: amir73il@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	miklos@szeredi.hu,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [overlayfs?] possible deadlock in __d_alloc_parallel
Date: Wed,  2 Dec 2026 19:09:13 +0100
Message-ID: <20261202180916.1232506-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6abfe422.7503fbd6.2d3f6.0023.GAE@google.com>
References: <6abfe422.7503fbd6.2d3f6.0023.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: VFS: per-fs-type lockdep key for dentry in-lookup locking

This is the false positive from the single global DCACHE_PAR_LOOKUP
lockdep class added in 59492f9991dc, seen with overlayfs on top of
another filesystem. NeilBrown's series "Fixes for dentry lockdep
tracking on stacking filesystems" (merged for v7.4-rc1) addressed it;
syzbot has not seen this crash since the series was applied.

I checked it with the C reproducer on v7.4-rc5 (overlay on tmpfs):

- with 9f611778a273, 11f6be214ba3 and a5478f5c226b reverted, lockdep
  reports the same DCACHE_PAR_LOOKUP vs. i_mutex_dir_key cycle, with
  ovl_lookup_single() -> lookup_slow() in the dependency chain;
- with only a5478f5c226b reverted, and with the series applied, the
  reproducer runs clean.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn

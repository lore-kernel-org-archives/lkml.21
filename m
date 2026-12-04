Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419908;
	b=DTCjoFAXRIBP7fDFAwegz8skowG1lfwFJZHE/Id/HNSQ+FUMgAyv/O5FLfGhzsx5v2Jr
	 LjRqFzwLkvg+8iQZn3QyzgRc29aRDYeDR/f2un3HRfX++BwowSrZb6+p2yREKSAxvBnRQ
	 C8+EzyHRmb/L/On3B3uqRwyIFIobhB9ZqulaFGslDDz0fxRLnzjF0r9oiW8HIzoTeE8Vq
	 yL9226IIcMdq9IbjnYg/ntGuuQxq17xBjEtagLcD5RDvRKCVYoeqPtcgWQHpN/XbETWaQ
	 VJoKxOuKbmm3yaw77V19TJW7jhSpzMO5MKHPMqRbD8y1vFsD/GKdl4SBCHwznQ4p1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419908;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ng61R68vwuy0CnWfaDSWYjex1rc1KH/HmmftfslBQDo=;
	b=GHJFbQW1Y+s39jNXLg0Zlyp4M7xlpdSUG99OkS1h6YjMxBqBJ8dWFMrTNqXlHEytg8TB
	 wcG8lTAIqODNNI3XKZ842fEcfd1nbS4WZrpWipskhwn6YQeYVyYHoyFWZFuCFQ21qTtoE
	 yXgWC2DXN3/JL8dGq69q7Pl2AX+ltZ9EU9K3/x+br+SjA0ZwTNrA9OJjBIi6eQBeOdH/j
	 ASYN+JNhbA1pdeyF5e5dCm5aNqsPp7nPon05a5bRSmX8HSBRMAbDbXuux1lR6JHHgV0/9
	 8xiQHS3bImgUfxi2qeTjogbqvLSINmkS2QbAA2ergIXkEoE72IHv/1JjmrxhRth4Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=inwtm6csnng4xlraetiz26z67m.protonmail2 header.b="xz85/GOC";
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98774606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98774606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=inwtm6csnng4xlraetiz26z67m.protonmail2 header.b=xz85/GOC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=inwtm6csnng4xlraetiz26z67m.protonmail2; t=1796419905;
	x=1796679105; bh=ng61R68vwuy0CnWfaDSWYjex1rc1KH/HmmftfslBQDo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=xz85/GOCXJ39h3cJ/P3QzkRaSB7z4Dd1f2cITIPd2UKYhnVSEv18TxaFN4x1Nd5cw
	 RMY1k/B/UG+DmofGaXCVP+bLrWyr+RIYf5sr3kUyVichFuZ4ctBx9DvFtZIizItb4R
	 KhKoRf0r0hyk60LcHSDULl4zcZuhpv82cAg/PRAzkkdMVNGNmW7aaWncKX/2PEcCGM
	 Kz8CZOj99IxN/F1vL6KHk1zLovVJzJiib7IfYI6di5YwsfBuzqG/Z2eDdktwQkj3g6
	 xuCul5XPHllcRTvDa+bBvK+GM/5ivmyVs4zqgp61s7T+sdbNXYNBwHhTWj3UmBOwn9
	 3WJWDTThFCCgQ==
Date: Fri, 04 Dec 2026 21:31:38 +0000
To: Shuai Liu <847807867@qq.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev, christian.aurichzm@gmail.com, yun.zhou@windriver.com, syzbot+5c0ed4f2974a8b100ed4@syzkaller.appspotmail.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] fs/ntfs3: fix double ni_unlock() in ntfs_readdir()
Message-ID: <179641989293.1052564.13872618358463134540.b4-reply@b4>
In-Reply-To: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
References: <tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: a543e626b716fc4ba878f211715e54c5751662b7
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tested-by: Ernest Borowski <ernest.borowski.git@proton.me>

Our test [1] lists a directory of 3000 files three times, so every
listing fills the getdents64() buffer several times.  On the ntfs3 tree
at 6ad211033e3e it triggers the lockdep "bad unlock balance" warning on
Ubuntu and Arch.  With this patch each listing returns all 3000 names
and dmesg stays clean on both.

[1] https://github.com/xerrni/linux-ntfs/blob/master/tests/ntfs3_readdir_la=
rge.sh


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371502;
	b=PPow1o7SCzKQr4FY3HB/KuwCydBQKEVR3ORqMspPGpY6gIgjSmV1E4WAPoK8Ruulx/jt
	 G/BT6E94uyDQLi8XsQzTAE6a182WbkuMU2TAXkZ3HmgWxpSKguqqwhQJAKReI4Dnh+S6X
	 bcIGNXckuiZFQ9QzwrjTnZFf02nTkL+296YmAa+LTj7r9yPyWzH6xEGtrVZ7LL81H2e3Y
	 98FyLcBQ6vD/8v7ox+jZQGqoi6xtlXLX+3N6DhOLsdLUixpOtxRplFT3r+VRGuyBIWqDr
	 KGcexV7MwMNcikBmlbx6KY3CvLO+3didxIl1U8a0kjJmw+04Dq7SLqg6G7fJmmjga6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371502;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xVSxmY7mEkvo+qtreok+B9kWnJbdJNInClipFyQaIVg=;
	b=zho4MC4y8jyRd1rWpq0deEAKZNDxTpghSCocC286EaquNiqHZJg/qBnJ6+6mgygPXjJI
	 FsaAHYy386455RF116Rw1cLUikZ6cJrS3duox+dDduRTLBsfJm8hFw/XhTk6yQqfSNoV/
	 Vz2bnn0DYfz9FWyG5adTgE5YljPTN+AiuDwf1LvE0XsxDOUlbmSG8maRv7ryI1veFRfa8
	 Sp64GIHqUtq/z/+YaGNsZzuTXZRiIjYSjQ74r+imIb6lVAAkrI9bF0an81YR+IBDsuW+C
	 DN7JBgOhQzxb+q7pTSXk+IXtF7pTsI16zvynwt0TzRrCWRe9Hhe/AUaFbe5N9kKURWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sJTdoVQT;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E961F606A322;
	Fri,  4 Dec 2026 08:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E961F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sJTdoVQT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796371490; bh=xVSxmY7mEkvo+qtreok+B9kWnJbdJNInClipFyQaIVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJTdoVQTVu6GAv3aIwwSvE8Y/G3YXphT22080BVQAvRJKzQLuzSQ3V5Ut4ruU+IOf
	 vNzIIvTV51nPCe8XSmlXV5vLmulDztUCHavveRGNn+IDqXiSCdk6by8FWSpbMxfaNP
	 FH6Mqfi1pXfXE26w362AywbVu0wsRH0niPixRUYw=
Received: from 1.0.0.127.in-addr.arpa ([113.70.96.231])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 13033E25; Fri, 04 Dec 2026 16:04:48 +0800
X-QQ-mid: xmsmtpt1796371488tjo5paplo
Message-ID: <tencent_C4D439A5C4E7FDE71500018B1ABE2089F706@qq.com>
X-QQ-XMAILINFO: M8aA1WARaoj141FiOUq5/dsnL5PGzBgnavIjQQqc5EJKK2BYzsD3NK2csnKOpT
	 3sgSmfYCKLsKUqP2WOdX6EP77X6HwJFBIRrTRJmzzYYsFGid27zU9jBcc1GdxCkYzZSEPopu2Q0P
	 bD2f7CAtTageQerfWm5gskEXGFFSOxzR+R+NaTVyk9J1OO6lU84dq9OHpfe+3F00uezVFKxdLGul
	 Exp8xqHhVnetaid37jW8YlS1R/zBiv41Bob/KtUZkGu5gx2Kdeh1TvivAkuuXfz5eohkMGhu+9WX
	 6/SNb0na8EWH06zaFYIbNUU/6h5tI5No7FCbzogqWpcxGeD5RiULGNI+3cY4OuVehRrYqnI2+FJl
	 YO541IDZ1fWt4oJuUuzCh5iNx2DIYgiq3VO/KmtGbAtMeyzOPpxV/biwaQfqxbNolBCnzq6ApWb3
	 tSkfsv6yZDRgS66QtRd+crthAA853adjAF/07yuxKTEvx0Wz/EWgaflxxw3J+JrhDWmKLOXUuMzY
	 7YpU34g/2jjyLZSSnceHBgi0LcpCSDKqJsIc2rOOexUS53JQvmmyKg5i3q6jWYkKnAVmPyFmRh+D
	 rYG1xNVL0a3ypPzP3O7L+Sxws/5k+BoYq7lLN7jL8Dd6qG1rJmEVp+VLyV9rw7wUEHcPlhkWP0mC
	 mcAoqwMEI8zNkvJhMJj6KiW0Ba5ht6Kv1xfaS3o/A7xwSBkjwlV3lCOt8gsmsjhRBooj7ulOhh+g
	 3TMpiygFrCnudGCCA4Trv6BmetsxCl/zSQ3Zty0WOr2CF8hkgRX+Tw8foUN/VNAL142tqRS7xdqg
	 s4ji7JTvIX1Atss1iFzb9vOOF9SuLS+0G3acliDyPvH0IPKBdqqFSuroaksZ8KIA2+FB2pJ7uNE5
	 6AKE/ay+4MGSo/O9X6RKs+IlerWTEvpR4SZUCu3UW84Ug/a0Vn68IFmKjCR2pP6Prlw/9BumyhW2
	 BxEGwULLiM+AokNWUVgK49Y0p92l/lIOVED8mcDoxd1Mzy6NMS6NTje62tFGSgqYsmr7x9xscQmM
	 +8Z1rgEeMubBTZOnGEpKmVrLFHUeqdT2UdUr3s8w==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: sthho law <17236081@qq.com>
To: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Richard Acayan <mailingradian@gmail.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH 0/2] Input: add STMicroelectronics FTM5 touchscreen support
Date: Fri, 04 Dec 2026 16:03:18 +0800
X-OQ-MSGID: <179637139834.34113.10398482825947992126@17236081.qq.com>
In-Reply-To: <tencent_8009C27B7F9DD74B6CDDE35EB5126CAB410A@qq.com>
References: <tencent_FF59822FDEB6E7DB1248F73F57D304626A08@qq.com> <tencent_8009C27B7F9DD74B6CDDE35EB5126CAB410A@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi,

I posted this series twice by accident a few minutes apart (15:35 and
15:47 CST) while testing my SMTP setup: both copies are accidental, and
identical in content.  Please ignore them.  The series is withdrawn and
nothing further will be sent under this subject.

It is withdrawn because of what the review of the first copy pointed out:
"st,fts" is a device family name and does not belong in a binding, and the
FTM5 support that is already in flight describes this hardware properly,
as "st,stmfts5" inside stmfts.c.  Patch 1 would only have added a second,
incompatible way to describe the same controller.

One transport detail, in case it matters for the archive: the copies as
delivered arrived without the mbox "From <sha> Mon Sep 17 00:00:00 2001"
line and without the in-body From/Date/Subject block.  git am still
applies them, but they are not what git format-patch produced.

The measurements behind the withdrawn series (FTM5 protocol on a Meizu
16X, chip ID 0x3936) I have passed to the STM FTS5 thread, which is where
they are useful.

Sorry for the noise.

sthho law


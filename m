Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624580;
	b=0mL/0VWcL7NrMxZHSISBue5AJwaoqud9+MO2fvpB1jA6KLNReLf87ppIwDQ6roh4Byh5
	 SUR8ouNF+Tu5BHsPU/DC7jfAFr4Irvg4WTEGaYC2oq+Ca5pcoLpqtw4nYDpocZWD3NDiv
	 FBrcNB43vhasnq6tEJnmuVIGS2bUmu9NJerLvMcXlu/Qtki5TGGPYgdBvNoS0ozfmy+hE
	 3bKC1w8Hy7DRpm+iSQ62usrAnSSwgj948pUEeXT97LqM6t7bDe2SRFaMtj/EyPlvxf57y
	 H4G7Wcg1X2q9TPypgj4c0suCS4+M/wPtO3Stf8iuevRXgErzhAOsBFs43BOauEubuFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624580;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=;
	b=1eTAlRVlyQUcC4ANLVT2MakIkPXFdfGn1Hkn6zlGC1R/pSTvgK1ZVe2wyeBiT5nRyKoK
	 tu4LfNk0FwJZlRwd3tB+crq2heZEgUpypK0msPaKgzLHz0pcsHf2xg7bp9McXVqWTbw8Y
	 uhfHyNPmeY7Aqm06CkTY5DuyKc+r/D8RjtgiJGjTLfeJNRP+bMbQS8rJOJb//Ac7Mp4fT
	 xAAxjuZ8GYdUbaYvJkdNOPIsr70n+e8GsjnQrChmcxzIhNHPMPYtyfv8iD2DLiNBDP678
	 5WcG0TfwhA7OW/DnxiIJLYOZ4uU3Hnj/9LcOS7CR30EuRf49aFVFYyD1b00aWGomvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=QKLgT0VO;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="YE/VGK5k";
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B556A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B556A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=QKLgT0VO;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=YE/VGK5k
DKIM2-Signature: i=1; m=1; t=1796624579; d=talkjune.com; mf=PGIxYXVqMmVk
	cjNyZ2RzaXlldHRwY2x5aGZ0aGxjNGZlcDNreHFzdXdsc3Z5NWJhNTJ5bmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:PnPWfXN29uT/rqLvrUSQjdOjRa1HDqGr/2D+atQsHiOGu+lvRNoe
	za+bLT4S2iHUhjC+t/gB3mQwqBN4Walwj1pDrhYX1Tih1BrC1VPG9JQbiHzKXQlBBu+G2+FY
	ywnfOajiLGT8WBwOfa4J90LvJyCtuuGo43fANplsQFSr4si6GxTX4tjQ5xYfetI9MTEJBBqo
	fAZztqCaI+UIz+MFkxeOasKFjG0SUgImbJ3dsJ6AGw0mhDjE+tVYMlPZBn69NV1xPbsDM8AE
	lIZpKPE1F/UpfIiQPfeieKCHUvSAOwNszkBa7fuW1bME3rayg8H08yyDXUh66TdVIT1lYJyE
	TA==;
Message-Instance: m=1; h=sha256:hDkGZELBSnzV3RFchyorLXulqHCAyLrKXycmAGBR
	TRI=:8f76ySQM1VxSZcLpX6FMMn0LKtYesTEjNcxfsebPnZU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624579; x=1797229379; bh=
	8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=; b=QKLgT0VOqbGgSNuUMDftyBau1Fy
	uGL6CNtJKsBiBZQU/tHavRZ5E4/RwbOdoB404D0ns2muEsREy8jO6c4a6FaNFfEstqQSzjgIFjs
	yu6ykKCzO52iufSpvIXj1XgMCafZRa+X4rH7bGbyMMyVnyFiwXB7UqV07bhWhsy1GYbYKqgzTo5
	6OxXxnZj8jgyqgMXdsL6dxk5gyQjNSfOFRoDTpR7TqJLePUjWOXgYlrBPmlx+N7aUb1hO9e/l7F
	Im/mmkZvzUjrlLYXBt78KdpW82woDpCweWPB4sNV2HJztzpUZU4Y50JJ8vMhib1NuTlWCP8V3+M
	yewEwYg+gXrIXnw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624579; x=1797229379; bh=
	8u8RRGo2uBI/iHwk1FXgFyLuxf59i6Z/m4ijijh6PFo=; b=YE/VGK5kl7encpvz7qzw6dKycbg
	gIF3OMyCtxoBGafw/kMCv2M624o8ABvYx0PMAxsHYU6e+gd4Z8beG0CcF51LzF1rgR2/syTEBAG
	j/wFhDoiCjui0/+IEDm2jZfuMVZVdTSIsiWDcYIdvfG7ADATFpWz7PzUhgmjU2SQ1qCDQUsc47A
	kGA7i4wfbz/Gi39I+BOpdz2CAIBLlvwnmw86oxBW+X0PrjyGBkc1CroesLKgThgz4f6prOHZxSV
	4z1CQn2+GF5jPme7K6DoSUs2jgm/3ycKEOCZ3Q/mvYKtGtU/kB9d+k5Ho9EMBYDj2nDSdpF+BYG
	9GKXoN5EKLywHLw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
Date: Mon, 07 Dec 2026 06:22:51 +0000
Subject: [PATCH 0/3] fs/ntfs3: bounds fixes for attribute and index log
 replay
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 7bit

These patches fix out-of-bounds accesses in do_action() during $LogFile
replay at mount time.

Patch 1 is the main fix.  UpdateResidentValue, UpdateMappingPairs and
SetNewAttributeSizes accept a record_off that points at the ATTR_END
marker and then write past the 1 KiB MFT record buffer.  For
UpdateResidentValue both the offset and the data written come from the
log record.  Patch 2 stops SetNewAttributeSizes from storing total_size
into a non-resident header that has no room for it.  Patch 3 moves a
read of e->size in DeleteIndexEntryAllocation after the validation.

Each case was reproduced by mounting a crafted image: an mkntfs volume
whose $LogFile holds one transaction updating one MFT record (or one
index buffer).  The kernels were KASAN builds of ntfs3 master
(6ad211033e), x86_64 under QEMU and UML, plus 7.4-rc6 under UML.  With
the series applied, the same images are rejected during replay and
KASAN reports nothing.  A control image that replays an in-bounds
UpdateResidentValue still mounts with the update applied.  I have not
tested against logs written by Windows.

The series applies on ntfs3 master.  It does not overlap the log replay
patches already on the list (target_attr and redo/undo range checks),
except that patch 1 edits the same SetNewAttributeSizes condition as
"fs/ntfs3: validate SetNewAttributeSizes payload length", so whichever
goes second needs a trivial rebase.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  fs/ntfs3: don't replay attribute updates onto the ATTR_END marker
  fs/ntfs3: write total_size in SetNewAttributeSizes replay only if
    present
  fs/ntfs3: read DeleteIndexEntryAllocation entry size after validation

 fs/ntfs3/fslog.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)


base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.53.0



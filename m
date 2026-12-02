Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208889;
	b=gTAIUHtNCgtbu6T/F9XV+hL45RIQ7SW+RATPXeRTWRc15oJrJ0geWLm9sBGRSb2c0ALV
	 3TWwElVCMeqNwo3RXJ18NhAoxjXxglWPgMUF1oIeQha+RknfHORYAqKq4Lt3P+pjlGh1t
	 H1B7U/nwPgIWeXs8kDrwUlTWL6HeQzZeH5OxIrhEtQ8iuZpPOVgCtmBWdiZmlqGWxmVQH
	 bzl9aggcRbudnu9YrmYeg01X879l3tpKRH3XYzsoF6tXfzFjOHk1ZEjnFM0GxcMQopOx/
	 0Kb/dUP5wUYV1uPWm1bZPeE9ghf6tgEQx5lk0gIMd0hBMEHebf9nabZZcfJnECKzumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
	b=rsCze7Q+HugW3zziyrIPethN/rRSLb4HDNGdbJhXaEmULd3tE+tqWX90MgVODdmTUtiL
	 oR7t2r+d5uLASO0wpBq8uyZj01XuxtJONTGdf/mH7mfkreseU46ZW5iKItkwNMQaCtfzz
	 Ln9K3uZgT/5wuyvDs+QLRPN7pr+IcNbueUx+srfXhfE1JNJ1uemshCjQXnYW1MIBfgqVs
	 TgRzjF4MsLoenEP0yhcQcWpf6kDArHYqnhp6NmzfbwQRnkruDCJHj6U2UgJcs6VUoWzs1
	 lViKmK6yyW0ERskIE1Dzj5GEoNizrEr+EpcDkWQ++m2XfnNWtmaNjyW4fY4kz8LvRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9592606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9592606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde84c9208bso656598a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208888; x=1796813688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=CGkTnavX9DPQh4fLa8pQO8/HraMJ4Q+sSfgMx1hUcfympI4vOwsDAHWJPhfWyRhFix
         foeD+lKPy3Cw9TbPXvrnKPgi19jBjxgBTq2/1WzNRgaZdb5BEc9TI+Fok5L19LFEG1hq
         xP4ALLDCGwsY/sA9S0bO4j1AJpruN16Qj5muzW1f9E5+AWWPWox/1EXoK+2Q5yFSrDTQ
         WHNw+rVKoIZq1l0ULOFqfjp3rkRhdE3Tg0TRKfjz+nMjoxWghK1eicGHV4QoicqxoYWJ
         IL2W6/ZPlbSkTJUG6Q8f9RC8IiWuDkNASNy6TIfOmVYyS0E0qMBQhZvSkoaKMv6L4pLV
         JRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208888; x=1796813688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=lSR4Jh1ylYqF/V7ztpLTjCv0iIxC/twoqf9mTNlMO20+/H75MYcy0lGwcKFa2xteHJ
         Z63ds7N/G/b6slG5rI7ZKvURjfvTNRm0NVeMYTSmHIlytqkx95EfRVifozMPXmfUw2CB
         Xz2meKrPfnEgPZbcG4oQtljtm1xehLjoRTpdoumlUPpVxQyHBT8W32zEea40vCK+nXnB
         rjLt4JznEsmdqXapsSEuo9c1m3jMZf1yhSMTRhofAoTuM+zX5uqMvJN1OE3TMWhuKo9+
         rDeg8/F+eNdM0pprmKCwQFsxlz4JEzMhRc3tEdLNpO4zj/MKzQ3jwKLHrIMHVtDeiEdQ
         VPEg==
X-Forwarded-Encrypted: i=1; AL+hErH+PhlYS2mynor+exE5ZUPXVAocuwQurQfknkht67ZC3chsmyyTXCKfLU0IlyZg0zgugq8IqJOAqDfpl2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z95WbFc5Ed1jAKuLkFViVIj/SHyAkprgLxE+4fzrXfTvFB5Ch5c
	wsGhKB38OtdhhicPc0qvdl4MFrQKSjLcmZSFw2FSyQLrRSYZF+evGHjQ
X-Gm-Gg: AZFdTZfOexgaaEzJIosezZrUSt9hntERHtErCfSomwx+8hXJ8yTD8CS2rgUcvo7RtcI
	+SbDdo+4oPQIPaOZyfzYYVt7jpKjdoA2thbe3msTHYQfLKACk1cg0+d4UTafU1k9SOlCQEVXt0m
	TU7xI/EGfqRNFJHAPor9ZtuOGQKgRIiN1QG3g1wGK1rikCoBmVjVh4ylw0USM20F1vLvvRRjUQ2
	pX68sgo/FJMJ+Vvkx1eEY1+9aTSPReuNTg0pmlZMNW2jSv//WSnUq3cBa/bV+ZqG5pnIYf/zrPA
	24weE06dM2F3n3ssli4MpaRk+BHp/UIelIsECLJeTbNtunfKn2umiGkcnyBaKcDuWGDnH6TGER3
	W3UYfRwQmWeFivVKocDF5U5jiWG+sXWQX42J9TRY/cKwBZMc+q4EoS6tB5yaeFMp/5UrcqFgEeO
	UvRnLRRxOSzaSYByUvAJJiw3ov4Zugbj1z22QP+v4mS/JEp97U4sHuqSMXn5YM4lWAXeJmaunmk
	UaQWdfBbj2QA3XMrLO3HYvZCCfhS3X/Gh5ns3wqJl8QcVlu2tIFNrITqRRdOqlPq4O+xyDzUM+A
	iMK9Dx9zaKKdVEO/cF8IMH6sabIkjHMZKElIw0aTSq2cQcehZg==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id d2e1a72fcca58-8c87b9cf815mr62425573b3a.3.1796208887887;
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1483288b3a.46.2026.12.02.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 10:54:43 +0000
Message-ID: <20261202105443.403-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202091517.367-1-junzheyu1@gmail.com>
References: <20261202091517.367-1-junzheyu1@gmail.com>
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

Hello,

Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.

The original report and reproducer are in the parent message.

Thanks,
Yu Junzhe

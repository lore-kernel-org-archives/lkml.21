Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719490;
	b=LRl5Tmv4s9gxjtEjnKTufLvkKY1h9sqmNJp8V4xx+Q8fs54MNPrB7LhUMV4eQ0wABin8
	 anjL7Am3gOnpPZqnNQcOJUycbRr5xN+JZmQAUP1hIMASexBwdH50aC7vMjYshlp3jpw08
	 eOw7dN1IHRkN1x9MnsfAeYZqlXx2A2BFStsmnkA3ZmD+uzA8H/8GiayKkekne30qQbkID
	 d+ArxnoWvrOmDZGZmC8fk3UOypAe+dhE1gDgNw7Ag5ae3zzuUqgnF//LqIQCE8//Ad7iE
	 zJPblOEmGnxAdrCLbp6+RApv7rVAaFc0Iifw89dB2VC4hW6EBiW8tEhrJi8rUdz0iUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
	b=0zwd5GxlcLMfTtmVvbZYONPqvJ0WK3HEwnjmlFNbT94/+AJ8pMvGR3f0nuhBdt6fqd9M
	 nmVhf6b5ulXqHKW9ppPTEfltIzqyV8wAS/pzE0TAWpDpG+r86l+lSvH2Vop5Mp6D3CtQ4
	 vM6PmM1Aw2xIB7/4ud91gZpIW6fb6oJ4n4l+j+aoTKezW4kzZlmo0yQ03i1fv/zO2T1cX
	 uNaj1ouqlj4lcCKLQGLYZUfAv/YD7GJJAgDOqqOnRoQ7P3nIEHBMIErtCyGbr7BbCx+ui
	 r9uJ1VrMJ4EPQohQo5+caKr0c02Li+3eUl6Spv2uRvphlUvRYUK3MwJiYpJDXjnkhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdStNU25;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A9F606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdStNU25
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso38012815ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719490; x=1797324290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
        b=YdStNU25jLzUXvJr+s/LJqPCbWZ7c30aundOFBkQFcEkBndzj85AlF7DHgOUrirOdv
         c5epuTgj1fXQTBMQ7UyqXe+iVbhZj5q06D14t5WMWyxBE2BMC5wmx/ElQd4HmCF1b8p2
         gbtbOgbmlDgWYLfGfmFA+d6NtEp75mO7TLR7l5w0dwvIuUJnilftthZYGiZih296YJlF
         cUOe4LDbjiXO6nEZyyPJ0TKjJxiFD5SxzIEgKneifWUn6gNoYPlUbnCAlUgENdbvgy3Q
         XMgf0Laehxi/dPP9Hnej5aJPva7NjFE+BvGOXpKP3HS/1/biADr9MnzFnSoFJhsVWlec
         /Xng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719490; x=1797324290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcAAR+yLv8Lj4QiSxo9knxrwINcNF5lhsyYqJPEBfIs=;
        b=aG3Fr13SB3+Sz/d4FVK4tY8wXd0hV1wxdzYXpXp5UhA/4Pw+VTrKiY22CFpCIacjla
         upQbr8dWSzBvw0FY4hVa2IzcV30pWPVQCBN0uRODiPTo304HYgBvb5sS6aSnnlLt9CTK
         oYvq+LPbayBZtX2QUiAOsZPz2G7+WrC+buTUyBcnpSKCaG61ixHxv5xSLY/ItFOEcD/s
         LkP6GRtH5FQCY1IhKASnrUeAYhMvy4iSTUayZ33o32n+lpQC4ktF3rid3s39oUKZhEF+
         DrBgUWqfF9BFdp832WrhOhXkuKuXVtngkG8tEJ93XvbQ7sIY29ySPJw9oEdKjwonEHyW
         VUjw==
X-Gm-Message-State: AB4q+uFDnE2hWKAW7u7SPnYfD7eK9Pc77pJIJYeq18N7TWIhK6+CQKEu
	uL0KtinAdPmvwW/hM8OVAQHqs+x8KcGdJGdg+7Y4v8Sp3eBvpTL1K0ILH3iKhoT6eUA=
X-Gm-Gg: AZFdTZdvv3IYwekqvYQ7yC329rNcqf7EmyMPGo4WsUf+OQ75IfY/U5bmJh5hYkwJcNY
	RmYVYeWUhsRdg7yVj7AH/Xyckwq18rBj+z3IF1Iq+5TJPv/o9M5FaOX6+GzMjAGgzioa0amHsgh
	L3NTKGJLEVf13Xpsy98Yt1Zi+PgvtIP52auhk+qn5EA0SqBppLeMlBuw3+RRCm4dE+ZxHrRUQJC
	B0mtiscWAMKEYCk3S2AtwClcNZmQXBpdEmBTfyN+detBiOCeRgOPUzWjEEGYrKhYlnESvBbabY0
	8ecY6T/54w93bIkNRIpt1WCK8tmbw8YEDtTm9LcdiqLpyT6DGvnbDPQHRSZ95sr9axpb+4KGfzX
	6j3xyeqWB05WVlkMHY7lqsCqsNOT9Svsy8h6dRDYVlq6xjnkhHdh+0mSSX/6engaFLr3iOX0O2U
	LJvM2Ht9K9V5V3iYEyjtbSpkvB1I9n1TwiwNmFoYp/bOZJAfPsoDSc/xmmqdfo1c74TBv8XnbPr
	xYkAtvZI8UKhQZMo1bLN3L76lTS5ItqHSsxLgjI4C0NVlVDX6Hpccx3FIGOEF82+W1UbSFK9HQi
	gm5fvcaM2ZfKI+n0VZM26VVPBJkvQAf5tpnjgZDCYFI=
X-Received: by 2002:a17:903:fa8:b0:2f3:fe85:1a2 with SMTP id d9443c01a7336-2f3fe85034cmr19787285ad.23.1796719489796;
        Tue, 08 Dec 2026 00:44:49 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm62917355ad.10.2026.12.08.00.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:44:49 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: sashiko-bot@kernel.org,
	linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	alison.schofield@intel.com,
	dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	vishal.l.verma@intel.com,
	djbw@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	unsung0317@gmail.com
Subject: Re: [PATCH v2 1/2] cxl/region: Fail region creation for a root decoder without a CXL window
Date: Tue,  8 Dec 2026 17:44:43 +0900
Message-Id: <20261208084443.17206-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-249945@kernel.org>
References: <sashiko-outbox-249945@kernel.org>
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

sashiko-bot@kernel.org wrote:
> Can this read of cxlrd->res race with pair_cxl_resource() during
> cxl_acpi_probe()?

The window is real: cxl_decoder_add() in __cxl_parse_cfmws() runs
before pair_cxl_resource(). A create_*_region write that races
cxl_acpi probe gets a transient -ENXIO, and a retry succeeds. Before
this patch, the same race could reach a NULL cxlrd->res in
size_store().

Auto-assembly should not hit it, as endpoint ports attach only after
add_host_bridge_uport(), which runs after the pairing.

The store in pair_cxl_resource() takes no lock, while the readers hold
regions_lock (__create_region(), __construct_region() via
cxl_add_to_region()) or cxl_rwsem.region (alloc_hpa()). The unlocked
store predates this patch; the patch adds one more reader of it.
With this patch, a region cannot be created while cxlrd->res is NULL,
so alloc_hpa() only runs after the store. I can take regions_lock
around the store in v3 if that is preferred, which covers the creation
paths. Closing the window would need the probe reordered, which seems
beyond this fix.

Thanks,
Unsung

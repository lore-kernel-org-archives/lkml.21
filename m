Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317983;
	b=UjEki/IANQKWmdAKSeUgMV34kNqW4hcQIga6Ecjbn9QSpQBvxcWRIfVifRLz/pldevpl
	 8ZjEm/ctwMrEROzQo7NsrazY9x8MuuWLHSwoo0TQpi7QgUnA+RmU0CcUsOKwVC0Hsav45
	 /m2bnr85E595AH3OYGzI5HTjv79LQ/TQ0aT2JcN9HvTDBA0S1DxFzHNZnMZ6zDUXqNhyD
	 5Iw5VrA7sQX1amcoShYwSF+cNfBN1+TUgWYAS1FmGhC+geqvNmI+1mmiXrbqF/5ex69Oc
	 xofG5ZoUYHdW9UJpVzC67GLxIeBgNGwe29hWD+206R3DxeQQeifxeE53Z0/Nbb3ZMyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
	b=XhbI9+dvxg1Am6fhB7Sa0pyBC7jZKkVGI9CrjZJ1R350x3w3Qfo1B8+p+AbmP+yLQAv9
	 4TKaYzSUGRuvGuNy0HC4kdFEl6e/2QRNzPZ/cattJV51I+pWwFJHZRaP/oj35bFm1HXIy
	 6BXP9HmxAuiTQbp1Iw9AItai9wnRiAXgyAgMIQgaLndJ5JN6OfPlQWUKjbK65SdFyxUzU
	 tOG1oHM4pHDJ756v1klBDjxW5ooefcs33AYfnmiZEBMDAHFgnTFAqgGJpaCjVV1LgrLe0
	 aH50YbzFD8rSr701zLiYbaqfdlKWjv38UhBdc9KmR8nu5xebnwfVrNrv+Pn968FUzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ybco56/0";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6C1606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6C1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybco56/0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so1085686eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317982; x=1797922782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=ybco56/0Dc5Cm+RDOoBNOTb4zy06aed8OsyZwWLZSEiuQOShQP5pVMdbsEBo/Kins2
         it1oNv3C4DHCQICw4uCWohn7rI4iV9c822yJKMP18Fwl5uX2Eo6IcNncACouMXVv9z06
         CdlDyRtOQ+OB5JFELhJljfRumP8yQ9iZpJHoXfz8dLeAvu1l0RVXs/VYlDbGbaMGjxgJ
         6+kiKGUPizhsEzibGkAlbrwM3xNK3vxGpX9Fc0MYLpm5GDFT1qd7GSaiF+fSvGexOw/q
         rnj/qMg7f5hspjWNuzs8019rfcxd11UNbajcfQSdmK+NBi5u5SUIsHBPK5/bht93x5g9
         PGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317982; x=1797922782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=aNCUwE7nA9R2y/fYqpJPjWolOVf+B3KOziMkzmkafkL5vu/01dJln2t7tedZf3xqDo
         3AGkUOXXJeSxh/JjnAlBoThjm5mjmhZXqvD5p50M8bEL0726Mx6SytSJLoP5XNQB02Ab
         lFaTb9e55FD7MfXNNFZoXS6HmD1g4IV5hlnMUCeQATjwyCozfHhB6yJ/bp2GkEeO3kMq
         hhDTTqwoET+P1ZJHztLlHvBLQvVaiAp/nfe20YSew9jnSFWcdygZHK4Iw8ryQzLeR3+Y
         zEDn6awC6dVJKXGZyRg+YYj3mcKjUAJibKjBfs9lOVkByMJV8yX6x271HtX+i4H1v7SZ
         re8Q==
X-Forwarded-Encrypted: i=1; AL+hErGjO/W6SwpUMIMzO4Avi0CzSUvWnTwQ3Jqp6D3VGFQDS6WcFX6Ul13ZjSmhkbAqmUywXFNatPZPK+dV7aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi4BRClLPOn0jqjolWIges1pvqfNHZJsai1kZe6eKl0aHjBi4J
	wQscsVNmeY4Ypt6kv+VVYB+YsQjiy0mTksYD3g7ZVdlU1fRDwTrrGAiz
X-Gm-Gg: AZFdTZc4iovVPcFGz+HkcEVzjLRiNI4wL4kNDN80SQ5cWzNhPbEExl3q5+H1IL4CF5Y
	0Wd3+6l3+XxCJl2lg5mAxeHbfzZTtjq9OrErqx+aw4q4dtXx7RmbdsSHo2BVK1ijYvFKU0t0vhP
	WY2CicntkJW9M1h/Vrl4BIHftG3O/Hwn7vgivZhPYp15yWVi8CY10NqK6m1FJE7bjAbYRPUjrg3
	hyraDYd5a9pKw8FkmwTsag5OrDK1y8xXQn+yUgDX+wJSCYJb0a1YGjRNQXBgXYi3fC2kBdaznLl
	tvnMnCwJseF/Af/BcN498KFbqTP0vF4fffTjIDj7jxFLYj502okPdWkU1ZwVPNpTzTEF1SMUZF7
	pAQz3kyvbBaDmux5jvPwACP+d+u0/FrnZ7t3weT7w3pl7cWPLI+ZnYSVO1jGvbPslMl+kwDnpMg
	WFaJA9cqAUK2481l5COmsaStA0fbzBfzpSKIf2cXH542vKib+MeMQo1kZF8mbdlL6fjYJFcVICl
	/tvWbAGtCNMxdg9YYVr2/tGE54rbze7zf9vv8gLvaU2UdRVBgHPgWduHT8wrfHog4fDo62FS2ot
	LZCdTn3H51w1qG9MMe1upswKkaJwb+g2+MIFAt7/HiFY6SEffw==
X-Received: by 2002:a05:7300:5410:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a4495421emr937820eec.9.1797317982255;
        Mon, 14 Dec 2026 22:59:42 -0800 (PST)
Received: from annie-ProLiant-DL380-Gen11.. ([119.204.109.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm2910682eec.8.2026.12.14.22.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:59:41 -0800 (PST)
From: Annie Kim <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Annie Kim <pulpannie@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio_blk: validate zone append sector from device
Date: Tue, 15 Dec 2026 15:59:35 +0900
Message-ID: <20261215065936.3243693-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123084701.2616027-1-pulpannie@gmail.com>
References: <20261123084701.2616027-1-pulpannie@gmail.com>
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

Hi Michael,

Gentle ping on this patch. It still applies cleanly to current mainline.

Please let me know if anything else is needed from my side.

Thanks,
Hyokyung

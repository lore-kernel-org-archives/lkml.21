Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214812;
	b=Ddbar2oj0HX45cbATOaPYZusA3Tbxf/aGxN6Cdgrwhpf0zDxEnAd6HaLEXeungHzLxrM
	 V7O1wrLDoMsXoDOqyzJE23KEqkqy2sPfiOnL9rUWKJXD3iodP2pKUyOPzbraz15POwqoG
	 kERIGGGRzn8E0GlG96s6i+6cY+5Lb6xeaQ06aws5JpMQ22OMLfNdoOb59YXYgArkpgrwC
	 dsM9hFFGyXO6SZvBIYwyNcfgM9rRv7wuehvrTIMdYGGP3qBJIjjZcDEPfP32sO4FcEEey
	 AjwvmtAMT9x1QOdv36Dujpe8Sw3fExNM4WSlgAdZ4wCmOkZhvvKwoiBfFkhOrfUAajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
	b=GuNSbbOS18GYaQGsDKs8z/jAiS+VIGqglewgXO50s9dM33kw/D2bYUOnEDQHwR9XmFEX
	 +t55Oudsn5w3vldUew+c6ulbW1U6194Zb16qL+OP7QkrS6+5lN+5Yc4B0ZTznCFd3GMrS
	 6GvuxIJG39IwzpoO2egOsCt5gjwlXq8jP46hzpXLH/6aoZQvOywcr7weBVfd+UsgKYUKg
	 vbvI8pGwOObrQJeYr0aLdOM46Ui8/pFpiOLAKNAjNsv6ohZKSe+5rqpwxhIXyTfc3OwyH
	 PZKZDxaIgyf3nmvHo+iYrSZWPWqDifUaIIb7s01cMdaf59ZdNWD8QqdrBRK54Pc73xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38359606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38359606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso4514083c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214806; x=1796819606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=w24pHAlk4uma0gqxWDW2AGk+GRYn4zIGiER929cv4lJv7BSOJYkFxUJlqsI1r3FmOn
         COECHJ8wqaO1/8EtRYTrtjvjSaLAU0fNV3qaxJ4USGXLgczzs0Y6EWQWUQeBh21n8YP3
         WIp9snIq4eKCVH3KlDeY9KAEx9F2QkSqeiZsYZ8eArXEUUxtPKVxzaRSHth2/RGMhW8K
         6+Krlat9gCOYktChNOYaNZ1XohnR1LCViNTJ1C3beja/molvinPRKrO9YdBJ/MY3UY0U
         PW7i4WZThaN1JuE3QWUGc+mFBP2k7+w5x5FdS9bGaZl+2qkTXqy1vNq12uR99THXPB6D
         pJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214806; x=1796819606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=SwgHhDPa41xngNuwTzY2QhAUenCLBR0n0Uf60pNX755z1CD2jzHsPQYF3hGEmuyrDG
         5rZUPi+YdHP+tQbwLkPLiMMNx3GXgeJzMvSMDd/LbOopezkXWVKe+iD9B3bIXYTkmLqr
         cw7lHgQqSRW7IfjmsP8jBDwwaDCRExsy6+R/jUmLtH/AQ/aXIkoHv6pS/AYoCyLNL6lC
         /L7ajJJ8POzSUwyIK5DaR0iCbDeCUJs95qSq4dsuMjcC+5m4FgSZs0/IPR/MF7tghC0c
         fuaYfk23FYtRakuE4HfPul1kOiOIgw+Ik9r3aheCcrUxoBrD2x21SPg7LMQzk1YwYVNP
         +fqQ==
X-Forwarded-Encrypted: i=1; AL+hErHkxmVjQJG83o9eDKYcYOxuC898w628E+daGOYAJPTiIXrEwtkEC1Zt5RW50gkz00E56veKovHaZH3o/HM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GlCNQvyM99qDoOzjJCpKsMRA95FaAwIcNbrx3fvwGDQnOdwcT
	RjVMoW0c1LveCMIGhhlgHWLG/yDwF1FsyESgitPSBe3WKyXwh7mz9IrM
X-Gm-Gg: AZFdTZdsAsqMCKBNN1lRFI9GRJn2536Dnqffjsb9/gNvjoZ7XiJoYQ0wh+/3QRrN4VH
	65Im8owhIBd51iwLffjCOimfTEmY61O4NBoA4w5Gegm6hgdBm5hfkM+6bmOAWZ9ewW5EbgHcqmv
	YU+LN82gcaZww1105eGLfX3JFuI0qeRc8x5O/Xg8QZC9TVbf3X+e4GEcXPynFw9iu0e8ORE6cCh
	VUXUr/hLI/8/KMQSW0n5zB24lj2gauNZZU3BUP1u2TBntnJppGdu5lHLVvnGaueF6o/Wbz91ZFK
	ygySnI7g7T3W5zcL4KHy0jMyl/NeeU1DRsxu3w36+OETj4G0inS/PSYrMBNECOa4Oj1t2Q7oECf
	9sjMQmXWuUSjGkUu1QF0bkd7O/azpPy381N4VPdpNUdosUjPprvqVYLRcDMzUMqulcTdQrlBOhQ
	Vtf88DW1Lmk5sHTcgqzAX6vqpCS/WMeUEdO/lsLPlEpmd9fmSGsJt5Np8M6rgxGp9JLX7zj5tYA
	Zh4KafN9trVL46b2VZJUscEqGCGmL+Wn/wN8qZCzVQR2TqxgxA/kNUYuEzAXf0yw1KgA2sz57AV
	QNuSBfCFskqAHvaaFb0=
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5568a32damr38491486c88.20.1796214806108;
        Wed, 02 Dec 2026 04:33:26 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:8953])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm86868873c88.0.2026.12.02.04.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:33:25 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 12:32:25 +0000
Message-ID: <20261202123225.45487-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

On Wed, Dec 2, 2026 at 11:34 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

As I wrote on v2, cw1200 only uses non-zero link IDs in AP mode. In
station mode these bits are 0, so this does not stop the vendor
firmware from working.

The vendor firmware is what existing XR819 boards ship. My series
"[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
from Nov 2 runs it in station mode. Now that the open firmware has its
own file names, could cw1200 also support the vendor firmware?

Thanks,
Pablo

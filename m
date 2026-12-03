Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320084;
	b=uaatQCd+DDcmvbFZLfsk+Ir0ob1M0dYt5jaa8evK+kdVZfRePBa8Ow/Z3iRaXMqGS8V3
	 cb8FXQsk613Oy77L3j0KQw2axsOtUS1S/xkWHvpRHU52WPzs8x+NVMXwzkHSX6jA5eV5I
	 QG/A2ZnQ6EzcBvBEpyoQfIX9LgKIk/skrnpiFkQ2jiArJVL2KxbXw7fGTxwrm4sec6kbr
	 3+FtooohqfIL2pcR4pFEM1KKQ0QDdlqsfVXmnwVTIqBDb8ebzjrpX83lhn6PSDE7Knsmh
	 5hVvp/TECqGnf5wll/uNZMjZqENTL70CNYHrpzsKCzZAwytP4/DVXiGHuqYC1qb131Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
	b=EXxrbpV4usKrwlnotccuVQNyyjYsKZB/+cHN9XyCJY27VvJebX/NqdWWHJs8O2qIgO3n
	 FHWNZxNNOcUWWrJ2hY4vM+Jf8HNU0nHsVI3kTTX/XUJ5jRvnaQ3xyC7ot1+twL1xioOpo
	 Dq6yYcCDovE38H4uU8coXbhpvU0nOoy2FVMCYLiPTdxXgvcYHZd9UUj0TXNHAbSskQJqJ
	 6wwCPUNAfKrnsEvcriIeXEu6TD8VpcvbxI3AKGbeXHwHFy2xW/6y4rnuUTmwpwwqkyGCq
	 L+X2+SPRgmo2IVNfFvss9ZZ/nf/hkdQ21faL9yFJB5og5L76i8FRvnmFoh3I6aFuQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/Y4/eB1";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAFA606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAFA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/Y4/eB1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so104515f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320082; x=1796924882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
        b=c/Y4/eB18NtCtS/3m8bLB/zZHFLom3NlAdulog3jHODQj0FiyUf6PaigCt0ZVYjWpR
         QeDWqZFFud23ryh57TIlK20Bj6BTzpKRCjY4IggCiGLQMJVb8nMdp7AE+9xQNW1OSrvH
         HR9HcILpZhM0O1/a1FwT5zeyC7GGHN04sh2d3KKq/q7UQOC/kogRppZssrbxQStaLEiF
         Ssj8Xn/k7csL1WCdcz8o3R4jr+ZDUOfmxnXXzwjkKx06oSUN7GKhV6uUWz3LTBxNtGtC
         yQsRCaRyfZrS1U3rZctlUIQqL4C7OWa6LflZMIy6Jt6kwfoJUtpbs/qfLNagC0zId2tE
         Xj0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320082; x=1796924882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
        b=DiGA21v/l7pE29Hp+JuFxrOUXUTbIMr4P1lQ1jhc02DkEa6U/pcRVGYbxbRmBSX+tW
         9nnJSCyIvoSiDQnd9iLNU513V8W8waIF+hd63UJxwhUBhe7WQtUF4Rh3DoUs5IrbrYFu
         WutPrqQobiZURuvw26JjQgcGqb3GI2u5ShvIiTNLot8nQNCIVapOE3/XPkKkW4SvPDqp
         P3+fGOshFLEnEjyKq2f4a5tT1TriH8gMX1ujuvBWo9r9f37cfkHgjNEDowYfXVYeHur6
         3EbbuUJXti2yk3CP2gdqxdVvve3MJDUTm67mwEMU+BgnD6Pz0VvceqoJ4LoQzPhIYY46
         J3BA==
X-Forwarded-Encrypted: i=1; AL+hErHFiGa8SvdswXHVisBoVckesv3s27UYWlA9RLnpPtD6rEUogdHBbRBrxfTN1dO+jZO4dtvoXFPQ5epdtjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kSzfs7UTmHHVDU2xw7PeI7ATZIO3EI6QLDPMBpjvRf38sZoQx
	jLNOIgdcQj+p9emYZczCcEhvCauxluqszRIMIcTPpaUkrMqKW1y8XruI
X-Gm-Gg: AZFdTZfu0AJ+Fj1vpWVSp8U8+jJA8C5ymLY54GEj3P3eGanGzHmoSQ5+2fieANhWMLo
	GP6ZujcrogCIO77QTPEpHsJ/gvTGRzSmjF5O3DsTdj8e9A5FoV8ssp04QPUrDmG+0ZW+i7KpJNA
	fqUX3MrcpfOKakd3Za+6nifHC/FyxAWrsNSdGEruos1HtNnjxUDYLtIr+bfAL0CTxtnZI363Psz
	dHmwPDJGjRmbYM1vk9GBVMvD8T1VbONnioiEkv9/u3jLuQwPxzM+Jc8NUO+fwYg5vA/tAzaSyOV
	ynnOB8SpUeeMsymJM8dDddjTZWITuBuTjnMpPD7q+Db0YKqLmCOlGyYdXx5Abk0dA43nDpHt+Fa
	DpTHTmrskrjihe9Gj3T80kks5T8WiHRWLYd6/HM8DUvbfujnrGkV4+7PmbAgxWn41AFPDal2ghR
	umGkFVxwxPboyTPVlU1z4ADPfT8ZoafdSZXBKbZLF29+EjQkNiqQCYFtJr2CEtwcuJ+6xa+PkWS
	LtRRXI07fniapHoZq4MX0zquOLq0wmZm0ewHijmhn+gs3Ih3pEKC17XJ77VVFvDhM7zRM8JmluW
	Qg1L3vJvfL9s76gnV2K/hSyuVCWbZZ+doqIMBQiX3/Ijo8W7hlvxumWtv3IAaGu+bpFRlzS1Xya
	u2L4P0IjGqod29HlnjG8rgVeOJHW8d/yQQWxvlKEQbrn7lHCAGW7dYjH679X37Nhv1w==
X-Received: by 2002:a5d:5888:0:b0:4a9:4dfa:c151 with SMTP id ffacd0b85a97d-4abb683b6c2mr79052985f8f.26.1796320082324;
        Thu, 03 Dec 2026 09:48:02 -0800 (PST)
Received: from PC-Marco.lan ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm492144f8f.15.2026.12.03.09.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:48:01 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Tony Garcia <tony@loafecho.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Simon Kruse <simon0x+git@proton.me>,
	"D . Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Thu,  3 Dec 2026 18:47:59 +0100
Message-ID: <20261203174759.58380-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <listreply-76b57ee473a13c274b13@loafecho.com>
References: <listreply-76b57ee473a13c274b13@loafecho.com>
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

Hi Tony,

On Tue, Dec 01, 2026 at 05:17:49PM +0000, Tony Garcia wrote:
> VIDIOC_SUBDEV_S_FMT with which=TRY oopses with a divide error in
> ov5693_set_fmt(), e.g. "v4l2-ctl -d /dev/v4l-subdevN --try-subdev-fmt
> pad=0,width=1296,height=972".

Thanks a lot for testing v3 so thoroughly, and for this one. Your
analysis is right: with no init_state the try crop is 0x0. v4 will add
an init_state that sets the default crop and format, as a separate
patch at the start of the series with your Reported-by, so it can also
go to stable on its own. With it, --try-subdev-fmt returns the clamped
format here on the Surface Pro 5 instead of oopsing.

v4 will also fix one edge case in patch 3: with a full-width crop that
already reaches the right edge of the pixel array and a single flip,
the window couldn't be widened and the stream broke. It now moves the
crop start two columns to the left instead.

I'll send v4 once Sakari and Dan have had a chance to look at v3.

Thanks,
Marco

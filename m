Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312659;
	b=dKGuy5ioyai2YXrj3BHoJpu0TeimTjmnYQkbLxnm/zjJp/Zc4bm/g1O3EC+2MVQ245mP
	 qCRJThXFat5mh0Vi52YCOa6UgZDWIhIYDs8R5zyQaVRMTC6I6N3K6jMUlGNt9g7J0OPLM
	 18oZUlWRpNPk5PxwmMPsIK8OdkMq96JKOAs1HZ22VGjUDsDFgGujYsDLQyF/v0mMATOfY
	 y2/sqsKo+GIKGIWjdhGPxKvhEsJzVfEx9oAe67TU2dyci40+K4pL2rzXbmbvherploPen
	 ZTtzUj2Qb6e0tX2oLAADQTTVUwOzRF6nHubmlJZSgd2c169WK5F5i0qktFJ+tPZHxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=;
	b=uS7E05sgBYugSHqXKLKr0VxeMBiThstiB5MfZtQiN4utIQwb15DLUeZoXp3zNlT1PNoq
	 aQBnPLKX3M8IQgnO9rDjpaIETc5lodcH5E+vjPsviT8B5Ped9fq99M3NPpiAIAgjDZsUM
	 tWqRme0zoeG0Tb2lbhyB5ZpD3ZmM0nYodyn/vn52zDLJpnGZ3fwnLK5HWSrLjwdXQwJdD
	 y6MAPwCzJLUMAhHnUU0ECFuLSW+ULre2sAuzEeHdyeHheqV1c30yxgDUI94FnryOFgxLQ
	 qmNrOL11GXj9FXWVboKL09grDYUBYOAqIf2n2pOHZQAfO0RiCKD+JdzfwHAjcTIHb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gCa4xKon;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A127B606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A127B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gCa4xKon
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b59dfe466bso8348076c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312658; x=1796917458; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=;
        b=gCa4xKonmOU0d/vpGCKzW5JpA/VBCl88RfE03zzSK0CJ48Qdz8MLpHpkBA8ijgPHRw
         vPtWfnLckaQiSR2KhMbsNnp9OCS+uHGJQdZV8sfaZSOxLxKxuJapElbdbzSlfHWbtiJ7
         0Qqtazrksn/nTovCD9Ibi5bH4pI5GWON1QLibU5sR5zezhSewnPQGa4W9dxc1aJro37C
         DDwTWfOh2ion2ZdSG9EAEOGcMHM9esbIhRoPRFFftvCIUvnUsES1aDOTwzXHxQ/OAbS3
         pDZKcG4xyJn4zPYFRBqdcUEpS1nPoOX4lDSLbEdjl3qgSBzGzeJa2Fi3N53IK7ygK1CI
         X0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312658; x=1796917458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qJv8HJLE8ms9J0FjZYkbDzUhM6Y8BmrcPrU7ohBsbU=;
        b=GdccIvRNJiDh7B/rhs3mYP8gL7k2YCGGHDbMWO8zKxbt5gqw4fGcvBRB7V4kfS+rMh
         BHIc2ONJwgC59GirfsqLrcSPZkTYuefDsLodNEBSP3DM3F2LOmVkpj06iDT3kfN5xMuB
         ix3MVF94HoxRoqIJQ/dtCK+GMkGqkWxG/5P/Uo+mBx/kqaPzpbsGDnSpcqAlqdfWOQSN
         XHWoXjx5Zw1Hg8eET74ffkNCiWKDSzbGWWj/+9ju4V6v2gNQloNksJJnBs80acnKnhGa
         TByL3x0OGRMR9W8wHJdO7mbtioA+gUFlKiikazus0lvioS63CnZYbLcpz/6KgbK7S5eY
         VPCg==
X-Forwarded-Encrypted: i=1; AL+hErFvc3ZaDEyUUgA0fqmDfR8MbXQccKksXjmoQfiqsvHevIKjZEA1L/yRpCVqfcqoR82SaDh7le+SZwmYuCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fu12RncjLCK5Ab2zzkrXHX1mvAMwUuU1XtYhM1pgUiAJ77cCW
	e8Q6MlfiWsILGGQ6o4iJ6b7KiAvRzq3VSpxYmoJBB23H1ogPkf0y5Xrh+473bJIeD4SJ5ctPfha
	/KbMX
X-Gm-Gg: AZFdTZeVNOUO74IAnF3/5rDccHrwcXzGh8V4M6tjVavz3XvxaSSbW6xXFbSLK7TtYuY
	B722yIHp61uLA6G2NiKtIfdUiA55sK34wtFK4n98QrVcRkzmGLo347miE2zPU0F7eTzmFK54Ddm
	e64s8BBU+uBuqFuD5UDQxypAE1AStdbyoRF2GXeRJvp8kA2ny4qaxo+HSTDILnatch6cC2TBTtC
	Zntarz9i3hxiob6o/IKsMRhA+z68btDVjGaPZmW8GPZHbWz2OYtC+XrXWjJQaSTjV7ABAEmUijV
	LaB6c8Mft9pjctE9F9ijW5FSkgdDXoNcaqfB9SeE1jenYd/Kemp6mJmjg+QAuSedGR8IgCxcVRu
	guYuV/iKxu0Jg2kh2oJYGLOqrdYgsarkOqT1v0D9PiYLWw+GokFn6WsVf1dPjfoxJaOe+Qwp3mc
	XbCvDpW9Mog4+rhmv3UGjVHKSn40tgJkH9y6Dkpri8TrrRa3EDz+A/RhIqb79scTt8XrVjzmv7L
	sqNCB4q9pmc6tUs7pqWZJCD+rL/hNNM6vaLLL/DuWJISsRV95orHbDV/SNUeWkQAPNqHsB5iHoC
	CxA=
X-Received: by 2002:a05:701a:c9ca:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b5568fbf33mr38213057c88.26.1796312657404;
        Thu, 03 Dec 2026 07:44:17 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm100450288c88.3.2026.12.03.07.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:44:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8yl-00000006mBI-48wZ;
	Thu, 03 Dec 2026 11:44:15 -0400
Date: Thu, 3 Dec 2026 11:44:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 2/6] firmware: arm_firme: introduce arm_firme
Message-ID: <20261203154415.GD1074888@ziepe.ca>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261127-firme_interface-v2-2-ab88b2d0b4e0@arm.com>
 <20261202164941.0000329b@oss.qualcomm.com>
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
Content-Disposition: inline
In-Reply-To: <20261202164941.0000329b@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 04:49:41PM -0800, Jonathan Cameron wrote:
> > +config ARM_FIRME
> > +	bool "Arm Firmware Interfaces for Realm Management Extension (FIRME)"
> > +	depends on ARM64 && HAVE_ARM_SMCCC_DISCOVERY
> > +	default n
> 
> Unless something else is forcing things, everything is default n so don't
> specify it.

It is a helper "library" it should be a hidden kconfig selected by the
actual FIRME using subsystem drivers, like attestation and TSM.

> Use the enum you have so we match them up directly
> 		[FIRME_ATTEST_SERVICE_ID] = { .dev_name = "arm-firme-attest" },

+1

> > +/*
> > + * FIRME version encoding
> > + */
> > +#define FIRME_MAJOR_VERSION_MASK	GENMASK(30, 16)
> > +#define FIRME_MINOR_VERSION_MASK	GENMASK(15, 0)
> > +#define FIRME_MAJOR_VERSION(x)		((u16)(FIELD_GET(FIRME_MAJOR_VERSION_MASK, (x))))
> > +#define FIRME_MINOR_VERSION(x)		((u16)(FIELD_GET(FIRME_MINOR_VERSION_MASK, (x))))
> > +#define FIRME_PACK_VERSION_INFO(major, minor)			\
> > +	(FIELD_PREP(FIRME_MAJOR_VERSION_MASK, (major)) |	\
> > +	 FIELD_PREP(FIRME_MINOR_VERSION_MASK, (minor)))
> 
> I'd just use FIELD_PREP / FIELD_GET inline. These sorts of macros
> often just obscure things.  Only introduce them if they save a lot of code.

+1

And if you do want further wrappers use a static inline function.

Jason

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873320;
	b=WQCft3NU1DL1RvYnfEw7eFhGnD3Epmp+chCosfpeNAd12aP4EZ/ZWoxaoICfMZnQPM4I
	 Rzo/7DiECyrFR3PvTPGy6JF24SsGdRWWjROCKiKIvvaYd90b1TuZrqAZ97PmfwXsXveKv
	 +ekNGuTy4oB7Cj+icrTYFySk0fpuzNIAVzFoSPHCD3ZomNubdiZo8lJjp2NQruDd93pGf
	 +qkzMn3C5WuZlvNy8ng4LT8J26ydMG29AgXVL6xYiPyMthJL7dq8H2m2sLQPIxbVGjdQP
	 ytIFOkILpcC7+VkvVExX+1B48cDGwwg8EzIIsS3aROQjxcxtSFMeJX7N5+mEltGjaLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873320;
	h=DMARC-Filter:DKIM-Signature:Date:Content-Language:Subject:
	 X-Original-From:From:Content-Type:X-Lms-Return-Path:References:
	 In-Reply-To:User-Agent:To:Cc:Message-Id:Mime-Version:Received:
	 Content-Transfer-Encoding;
	bh=XY8mUzlUIkGp907P4yX3nNzVS2YC9zZVdEez9eVKhpE=;
	b=Ggczw8IpN+NoVwNBM4Gh+QGUVtSdYS1buJYPsULugRqPCTI4uPIQqgDh9s1dkodUlJDh
	 YLjU0wFNbEH3b2qsZLYpJ+E61IYVUxL9XzeiQskxTcnd68M/hqeohtC5s5d3SVhzNokH9
	 +5P90+bsgYIXkD4+aR1PUGuObhnNkZVnWsZm4K/9otbEIsDqYb/t4+J50PZS+n1gdloLn
	 IfkDdg00bSrT2l+90Z4ooYsv5tIHCaEP4iouWBX/9ET3JQmSOvdTErC4IoF6QFJJ9s17/
	 tgt0vUg3pIcQ5DV1TSU1k0r7V4SyYQwofehS3BFhzrkzN76TkQT1QisT3EW5WssHyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=kXZpDDIv;
	arc=none smtp.remote-ip=209.127.231.42
Received: from va-2-42.ptr.blmpb.com (va-2-42.ptr.blmpb.com [209.127.231.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA07606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=kXZpDDIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796873311; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XY8mUzlUIkGp907P4yX3nNzVS2YC9zZVdEez9eVKhpE=;
 b=kXZpDDIvLoNlJjqvOh896Eq6GqCvBy6mFr+6fU+uewkavxqkrhugtjP9N5Jb4jHx/hk7P5
 qIXJ55iYbIyiRin4XzZbHVRjOcGtyDdI9z41S0odCJPhQfHcjIXen69CDglUuCNx4X0qC6
 Oe4q8YPhLEb1O86tXuoU3xvrDeqxpGBrE4M26orvDybmPK7K/iJd6IPZ2Jp34Qp+bQ2Sf1
 PBa3mk7mMJv5x2kB9KADaLPxC2dXh75/adVgYcWUyU3Nc7WQINns4EvyJ1jZ42OrnR05aH
 7gJbnMeG91Y0zw24zz3uSP1xkzw1OBVwxpdYZ56K88MLKblnjXBKlPMCLhb8Wg==
Date: Thu, 10 Dec 2026 11:28:23 +0800
Content-Language: en-US
Subject: Re: [PATCH v8 1/1] RISC-V: Add common csr_read_num() and csr_write_num() functions
X-Original-From: Huisong Li <lihuisong@picoheart.com>
From: "Huisong Li" <lihuisong@picoheart.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b1a1c5c+ee2db1+vger.kernel.org+lihuisong@picoheart.com>
References: <20261115084218.951411-1-anup.patel@oss.qualcomm.com> <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261115084218.951411-2-anup.patel@oss.qualcomm.com>
User-Agent: Mozilla Thunderbird
To: "Anup Patel" <anup.patel@oss.qualcomm.com>, 
	"Sunil V L" <sunilvl@oss.qualcomm.com>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, 
	"Atish Patra" <atish.patra@linux.dev>
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Paul Walmsley" <paul.walmsley@sifive.com>, 
	"Alexandre Ghiti" <alex@ghiti.fr>, "Len Brown" <lenb@kernel.org>, 
	"Anup Patel" <anup@brainfault.org>, "Will Deacon" <will@kernel.org>, 
	"Mark Rutland" <mark.rutland@arm.com>, <linux-acpi@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	"Anup Patel" <apatel@ventanamicro.com>, 
	"Sunil V L" <sunilvl@ventanamicro.com>, 
	"Andrew Jones" <ajones@ventanamicro.com>, 
	"Atish Patra" <atishp@rivosinc.com>, "Nutty Liu" <nutty.liu@hotmail.com>
Message-Id: <7e356202-a39d-4e12-b275-6969fe7afcb6@picoheart.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [100.86.208.25] ([58.250.106.103]) by smtp.feishu.cn with ESMTPS; Thu, 10 Dec 2026 11:28:27 +0800
Content-Transfer-Encoding: quoted-printable

=E5=9C=A8 2026/11/15 16:42, Anup Patel =E5=86=99=E9=81=93:
> From: Anup Patel <apatel@ventanamicro.com>
>
> In RISC-V, there is no CSR read/write instruction which takes CSR
> number via register so add common csr_read_num() and csr_write_num()
> functions which allow accessing certain CSRs by passing CSR number
> as parameter. These common functions will be first used by the
> ACPI CPPC driver and RISC-V PMU driver.
>
> Also, the RISC-V ACPI FFH specification allows arbitrary CSR number
> as CPPC register and the RISC-V SBI specification allows arbitrary
> CSR number as PMU hardware counter. This means ACPI CPPC driver and
> RISC-V PMU driver no longer need to do sanity checks on CSR number
> which are now done by the common csr_read_num() and csr_write_num()
> functions.
>
> Signed-off-by: Anup Patel <apatel@ventanamicro.com>
> Reviewed-by: Sunil V L <sunilvl@ventanamicro.com>
> Reviewed-by: Andrew Jones <ajones@ventanamicro.com>
> Reviewed-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> ---

LGTM,

Acked-by: Huisong Li <lihuisong@picoheart.com>

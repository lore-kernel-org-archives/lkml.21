Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966140;
	b=Bc8ZK81yKhVj6FAa5R4B7AR45qYMXxiFPqzJ+GIYWWhLJfI8m+OdNhY71yG9kWCAOk5K
	 niX+CZV8jQSSWNOo152a7bpY1qBIOvaViwKe7Bl8X19otcwFGpcMhoI6QzK+rIedC3/fR
	 OkmH2nFx9Yji+M6/7hXBSRI/V4RWrbI3SqZ2diUEahbMRLSdmxF2+wDWRFxgY4ZjTEeMN
	 5QA1xY4kBE82DZw2PVtWjO7UA0JZMLvGRakC3zVywLEZ1+RFobZcR/+NubSqDDoXJVErz
	 K1ynJlYn+6Q3SNzbNi7swC5DVtlQq1Ffmv3g8YB2FtDVq9l06K2hgBBTSMu52H835yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
	b=DATIBVKuZJXVV1YA9QYFTS07F112w1yqSkjNIJ8YOj1GZ5kwIo96/YzOHZxZ1f/dLLzl
	 qWTAoO8XOgmIRK/3XVpc9vG+wZA7a1pzql4RsE9Li7WohcZDTCkkAiHGHYlXL+GsnHvYJ
	 pCBk8huMw6bUEuJsj7cjCULe9gcWuu7CGPJG51rALznigHStL6UVJVRTSX8it0qgnkK70
	 es8oTQUMUal0tRHWkHniqjuBlKyFW4SulnCLvF+6SpKcUMJRGP/MnlwEPd73eJZkWnLi5
	 LN8d2FxW7ASf4skqed6ZQw6cJbzVjgDvWHPJeipg/UUuqFu9awQBEvVb4ZpCHykEQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="JxYzm/OQ";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3777606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3777606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxYzm/OQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so736793f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966138; x=1798570938; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=JxYzm/OQ7r1QDIHPuCgw/Q4ROtbixAvb7AbgoUKHpjl8NATovvBLiPCKeYZUTzi1mh
         NpQFJoeRyVmOMzna5Y4wPjml3mXLtW+zyizy2dP2h4+oUwMs1khBjcn70z3s00hfKVf0
         l8gPpghswximEcedhXDpdVhr8FeYuERrOPT/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966138; x=1798570938;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=Zg3ESWiQe1k9ixRG1x1awgRzyy7xs1iujRORHM3NBQUtpeQEGgdMODFrVFvKkzyRNY
         UJ/q8KPc8QLO+PvZDNK2NiPNKZzEYTxJ+qgWJZxce2A6pBS1ANLrV+wS7KnD3+PfUTKe
         yRT/gwCANVx+CamBWnPV+FUa6xucEk26bNOmObsMXXP2ETAYQVteevN5n0tVPhFt/p5L
         w4qyo0Ag/0xf2sCBZwrE3Q2R19Kwyq6xEyqdgpaoL1kqW7xZ/2KtHc5Fej3Kt/DWkp8z
         y+FSktgM6MY9+cVcSdUjK1C4aB3732P1YPqDNt6ylkpzzSpEq3e4cq1GGf9ytCu4xcT1
         POfg==
X-Forwarded-Encrypted: i=1; AL+hErEEdFsV+2jRJOw3iD0txCkCtaq4rnBcT4MfbfmEy+/83c+ziovdy49UaFJ0025eSwjNiAhNY0CwTuMwO9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiEb96aw095Zt+12DQ3CSxqEYQWchEtuRmIRwFnRWLB2+iQJyg
	i8weeujesJjLERR51lblMrcGPuiaaUdUvgeLR8BHzAmcpMGHTH1YvcjUNLtkMgk98Fo=
X-Gm-Gg: AZFdTZdKpaDNkkChOg8XlWcqAM5pfXtccl8vpaa5CHlVQAzxELnfXFP9iaW1JQOXEJ7
	RlA87Zn9+R3WE0SS7GbC8xncSoB/Y2etTb9K8QrD5wiTFcS+gTCcITUTFCxAImnn8voLAauXja6
	gzhp1Hxa6kUFPpKvnSiogRGesKgsnXMIFNHUWdXJQZbkMVRq3xzLgnV2L1VN0lHVE/ZPSjR7SQe
	seETnmkdrU5jtwvgUcIMyIE3ZNzQA2GsWlMnazw5k45NMLTD7ynBXka4yThgWTa/eX0IpoBrb2f
	lmek4juRr15YfybMPT5poyeUfi66UpeLY1RSbgah12rGndx6h525cSyBq0989DtwDXROLjrNvX7
	LjiyjAYGldcqACr63VkobpSX+WYoYjW4XBSm7H50qnr5mKvC4NT83qNp2vpOX1W6VY0xqCoxHdd
	Q5YCFTOcifAA3ICZCq6J81sWtCtTsxsXXmkcnGLZcXwrbi4zSE/MFHj2nqtd3ynq063xyT2gyhJ
	hpuyZmi+xHOMxo3LVnIUGmIFWHDglLw9uED6k8pD8PwxjRr0LqzaOaitsvHSyJ671LuXrqrNCpa
	Atisx/esR1keiozJ6Q6iMqcvqgwLCZlOvAkeArkm2OpcHnPEy0udyjvAwcWTzUJdTuFp20TDgWs
	5ChEMqs44+YaBpn7Xqd7fYidJI0UZNRkOBBBi17fD9+TuypBipoJCQK+uU4r7cFu5xE4+rg2EcF
	9Nv+ArfAnkMWqNwwXwYmSPdFNDlnNDi6TCXQfvyZLuJrTn5yOnadqs3sGS+3NrE0UBNDKtuCCAq
	Aujj95Mpwqm
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr3961361f8f.33.1797966138309;
        Tue, 22 Dec 2026 11:02:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm26453607f8f.40.2026.12.22.11.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:17 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Message-ID: <ayrJNwdvEp2YwKsM@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.3863805247396681837.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.3863805247396681837.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking
>files/retrieved stays 2) and calling luo_session_retrieve_fd() with an
>unknown token (expecting -ENOENT and files/failed staying 0), to cover
>both cases documented in patch 3.

Good idea, I'll add both.

>Calling read_luo() before luo_test() fails instead of skipping when LUO
>is disabled (or /sys is unavailable). Save any open error here and check
>it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

Whoops, yes. I'll fix that in v4.

>With the patch 3 change, please also snapshot sessions/count and
>files/count here and check they are 0/0 in stage 1 and 3/4 before open
>in stage 2.

Will do.

Thanks!

Chris

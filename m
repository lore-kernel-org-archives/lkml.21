Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757274;
	b=z6YwmuL0PoiXqFVY7ik7g4G6K8czhazpBZrot82IVSbSCSB+sr1y6wpl77y6qgagMONS
	 LRqhv+yweM0F30f/s6azmO0qlXGBIr6D5cfz221MqQFPcXNsJiK25YxojwxUSQ6J2M8un
	 w1GR/cKMz6TV2RaVmi0GKKmGv/2eOHQz7DvgdSxUB6fEu1MuWJgH1ZXHnu6Qo2RZbw3eV
	 Dlk0XArYDxeU5+DK22BOKdbLLvbQUrhTl3uxtjmExgFS6zpdtuHQG6FClHmv7/L0bwMOp
	 d/qu3PhVbOJZAi+0AhzfIwUpuNN1TOfHP6ApyJBl11AkkrEC7RlY7y7wegJA/uUO2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757274;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=igOBiwQpBp+aUiRndIpvscjp3pHd+VgDnzpB2xIRJWE=;
	b=Vd6WioneZfGX4SQbpilNA4/T8jLoQoGvKMKZ3B5ZpWrEJ6P+A40r40hDYFDORH/RuYKy
	 eAshcB2k2SV9Y/dDfo0gjzPiCAg4IlzAlgc93/zgDdW/LQscW08EzLk01y+T+tiGYMpMj
	 Mrna8VKNoCAblNqmisuPAHdgdlzaBOoQ2lPbB4UKk4JH93rQdERi4fY6dx6vimdBdw8eR
	 w5XK6bvn/zFtqizbCfAmQcbh5ZqXfoBjgSLxbARTcyGggX99i6d0tyu47wy9w01xc9rxr
	 ca61lQx32F3Ead7MdLCCvVGmib53Y4SXeqsVZkT0u3VYvtp5h3NCbvjYzuH0fe5CkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eVjndj1C;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A816606A31D;
	Tue,  8 Dec 2026 19:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A816606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eVjndj1C
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 885621476;
	Tue,  8 Dec 2026 11:14:30 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2AD463F632;
	Tue,  8 Dec 2026 11:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757273; bh=5qnI1buLs4dW4Pt5JLrKaoxykng1ExmzICl4HeJFiCo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=eVjndj1CZSFugMxdYfqa38r1sHFr+3yoew0N23uHfn725+wsjzXebYnQkfbD0JuY/
	 y4KyxkUL7d8QgBeVvVNzbk7mFhf6asFCH+Ag6UKoBPiEdu6VOaEvpu0oThW8ePZuvn
	 G3eT05Lx+ubGIgwl5bWTYR56l5YJAdLoMncCN3BQ=
Message-ID: <68a36e64-514b-43b1-a0fc-ccc24aa91c62@arm.com>
Date: Tue, 8 Dec 2026 19:14:29 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:33, Songwei Chai wrote:
> Add driver to support device TGU (Trigger Generation Unit).
> TGU is a Data Engine which can be utilized to sense a plurality of
> signals and create a trigger into the CTI or generate interrupts to
> processors. Add probe/enable/disable functions for tgu.
> 
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


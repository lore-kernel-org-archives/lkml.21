Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757159;
	b=lPLM5P7BWaJdOgWCa9YrGA3vc84zXuNim/z1ruNuOujOoz3bgfDvxhljs2i5BswvAMtG
	 UMgQAMWsjI14amIe00fYY6IhU7+ZkN+d8Hws7Qujt+GdsRiSzpGt2HrarTGsZYFqwnQpk
	 r5U11eVFihMfc0gveD0YGf7hUnK4F0sy0U9M9W4z15WF079TDLsGR+0KFIrBwAtgNfGwO
	 0AxZHbdP+LEkMdWhNq/pdh8lJbctfmQNSeDmXl8+EaP9BnOLHNsNE8Gj3PKo7QbTixvCp
	 PwhDRvscW0u0xGx0WRzeNfzwn6BbNaKo0tym9cAJZUybWGETuz7G2SU6L1nOb1Ik9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757159;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6kbCAv2+8I56sko4RgkFsL9RVp5EVi38E+aSmtDyLOo=;
	b=igv3XsZJm0y3UO+3dR9yMpLFnaR1Y5yL5neNqKfGFEqxgeB4DL1IXKhNmGfQy3myAhYy
	 qBG9bICjle2TwmdFHpVXMUJr06LfY3V1XkOD6Ft4sUtdiSuegG+f/dAS4cFS9GLoaT9G5
	 0+QB6sMfl5Gemz0KXJd3VvW6mxjifCxVW0NNBX3RMpGCEXEef8qRz2rp2qHZ7Zycl/JNf
	 a3709Pg/rGlpbglj44iAeWry6PvcYkEjDnlScpRZAxQ7s40bcA/dAc9WkZnzDbDTj8dsN
	 JwZjFhUSPP0LegC1v8vu8owNXOpLDgiN5t1ff+OoBt3iCDOMMSwR0ziJ/7J/P99CXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VHQuWcLV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41052606A31D;
	Tue,  8 Dec 2026 19:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VHQuWcLV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9B6661476;
	Tue,  8 Dec 2026 11:12:35 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3AFC33F632;
	Tue,  8 Dec 2026 11:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757158; bh=Z0b+g5ywwJwoGdWJjFl3uSbu+f1cdH6DkleFpqN+nco=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VHQuWcLVGwFYowxb/3gs5IlZyPB0CBYqwAE/3hwPLIYDUufqmMkI6kjeLRPAiD2ms
	 0YGILpn6oEfCt9QJzI7715ARNB967AIBS/ZoYGX6rEdZbHJQ8U/edjuFPqw5ITSlC9
	 cHznL1ZkHq6rv73EDZxQLTu3jIiGKsbglwJzCdns=
Message-ID: <bfdb49ab-4ae8-47ab-b978-4c3998fde5dc@arm.com>
Date: Tue, 8 Dec 2026 19:12:34 +0000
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
Subject: Re: [PATCH v19 1/8] dt-bindings: arm: Add support for Qualcomm TGU
 trace
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com, Rob Herring <robh@kernel.org>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-2-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-2-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/11/2026 07:32, Songwei Chai wrote:
> The Trigger Generation Unit (TGU) is designed to detect patterns or
> sequences within a specific region of the System on Chip (SoC). Once
> configured and activated, it monitors sense inputs and can detect a
> pre-programmed state or sequence across clock cycles, subsequently
> producing a trigger.
> 
>     TGU configuration space
>          offset table
>   x-------------------------x
>   |                         |
>   |                         |
>   |                         |                           Step configuration
>   |                         |                             space layout
>   |   coresight management  |                           x-------------x
>   |        registers        |                     |---> |             |
>   |                         |                     |     |  reserve    |
>   |                         |                     |     |             |
>   |-------------------------|                     |     |-------------|
>   |                         |                     |     | priority[3] |
>   |         step[7]         |<--                  |     |-------------|
>   |-------------------------|   |                 |     | priority[2] |
>   |                         |   |                 |     |-------------|
>   |           ...           |   |Steps region     |     | priority[1] |
>   |                         |   |                 |     |-------------|
>   |-------------------------|   |                 |     | priority[0] |
>   |                         |<--                  |     |-------------|
>   |         step[0]         |-------------------->      |             |
>   |-------------------------|                           |  condition  |
>   |                         |                           |             |
>   |     control and status  |                           x-------------x
>   |           space         |                           |             |
>   x-------------------------x                           |Timer/Counter|
>                                                         |             |
> 						       x-------------x
> TGU Configuration in Hardware
> 
> The TGU provides a step region for user configuration, similar
> to a flow chart. Each step region consists of three register clusters:
> 
> 1.Priority Region: Sets the required signals with priority.
> 2.Condition Region: Defines specific requirements (e.g., signal A
> reaches three times) and the subsequent action once the requirement is
> met.
> 3.Timer/Counter (Optional): Provides timing or counting functionality.
> 
> Add a new tgu.yaml file to describe the bindings required to
> define the TGU in the device trees.
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

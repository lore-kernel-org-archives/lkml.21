Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332537;
	b=hMmlaCN4Rf6EOGXdx01Z0X12s50A/K8RvA/33atXhzwGbpZHO8KMukeULegt45fW8Vxh
	 zVo9fZX6dcgqjSLqFX9o77do2AvNe3m2xWybTf3Y9irBTFI995xB89iCk8r2U8FaIgaED
	 MKASgL+jD+dGI0Ulue2d89KwZE13SaeJjWjML0B9HSWgvHj0XD2njYaybb3xgjizeHKw9
	 8LA0qvYlvScklSy8LvJKmvSO4wQiStEqLa86ViLn/INiimyPiDPP2NRa72kacEYw7T/wx
	 x+uwsgWfd9QPdUySVnIIGxmJDBKGyrWm4GY7lFNhb2UjS1z5pKJMMhD+NTz+1gJ3GFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332537;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jxMLgqZs/iJs2R6eZ+2WHoa5Cs2Dy71MEE0b1GXAtzA=;
	b=PCw3XIqxrT+V5M/w08Ab8sR3aq0ygCriwJlsy8FELcba+GTHbWCkGVYM6q0j9004MjpH
	 9XPzdxeFN9klB/mPev1QVRIaRiobeKea13WnxmAIjSvrYqykxVA+CtG3dHnONDtxZuDeT
	 UreQ2cTseeJCqLvMj+snhphGvP+rHvjYbny5VEkhM1ssbEC6OOfPlz3qx4sD3o/IBMEHy
	 v36jewtwgzYln9wHDv2xnXp3NVqKPGHxdG+FuiUnPvESpCLQEcXDPJKVss/x1JY3xZ23N
	 AKfUPUs7J830WaFsdw2QbpOndhGJLbGVVZVN7fxc2zE9lonJKfl0Mx+eGxvgKodXE5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hBDT3Zzq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92791606A31D;
	Tue, 15 Dec 2026 11:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92791606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hBDT3Zzq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 432E2143D;
	Tue, 15 Dec 2026 03:02:13 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 246853F86F;
	Tue, 15 Dec 2026 03:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797332535; bh=M/4Wximbo0NEnMQi3JbpJ9FOIhFArERX9p5C06kTsHk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hBDT3Zzq+IHn/aXVfmiGU0qreoFZPllf7+sc94yUjyi1O69xyqS5WTpwF6E1hWF93
	 mgkXl/Gc/95RW30yIKsMnMhhdevof3koh/eDJuVXB9uxCvZkXkgi+pHOaOkiDBb6w3
	 K8pBHTafGyJut+G0w8QA8lCt3ca3MkXPc2ExvzgY=
Message-ID: <b05cd9dd-f6c8-4b9d-937b-5d6d1765a14a@arm.com>
Date: Tue, 15 Dec 2026 11:02:12 +0000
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
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
Content-Language: en-GB
To: James Clark <james.clark@linaro.org>, Eric Chan <ericchancf@google.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>, Mike Leach <mike.leach@arm.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
 <sashiko-outbox-264408@kernel.org>
 <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
 <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 15/12/2026 10:46, James Clark wrote:
> 
> 
> On 12/12/2026 04:00, Eric Chan wrote:
>> On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
>>> [Severity: Medium]
>>> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
>>> ETS device twice during kexec?
>>>
>>> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
>>> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
>>> kexec, device_shutdown() runs before machine_shutdown() offlines
>>> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>>>
>>> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
>>> csdev->mode were already CS_MODE_DISABLED.  The second
>>> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
>>> claim tag") in coresight_disclaim_device_unlocked().
>>>
>>> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
>>> the hardware disable in tmc_disable_ets_sink() when already disabled
>>> would avoid the double disclaim.
>>
>> Hi Suzuki, Leo, James,
>>
>> I verified this Sashiko report and it is a real issue during arm64
>> kexec: device_shutdown() -> tmc_shutdown() runs before
>> machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().
>>
>> Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
>> tmc_shutdown() (skipping the second hardware disable in
>> tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
>> concurrent enables on still-online CPUs cannot re-enable the sink after
>> tmc_shutdown().
>>
>> While auditing this path, I noticed ETR appears to have the same
>> pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
>> re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
>> mode) after tmc_etr_disable_hw() has already disclaimed the device and
>> cleared drvdata->etr_buf.
>>
>> Would you prefer that I:
>> 1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
>>     for ETS) and send a separate fix patch for ETR, or
>> 2. Include the ETR shutdown fix as a preceding patch in v2?
>>
>> Thanks,
>> Eric
> 
> I think because this is a pre-existing issue and it only happens when 
> kexec is used while a session is also active, it's not necessary to fix 
> now.
> 
> I wouldn't even fix the shutdown path for ETS, I'd just use the same 
> pattern as ETR and then both can be fixed at the same time later.

Ack

Suzuki

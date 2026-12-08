Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747883;
	b=ui2OvT+JMe9yMK/R4OFNHgjc53+v6GEUq87Ta8R0aWRlWUtzfFOV4sHCXTpxFfD2LJoI
	 p6Ex2FAfrsM9yFfGpSVLQvcs2xbGTCeZE00F19j5rXE4CeaTLG6087MdYc/FOeOxlc85d
	 F9m4+kNVyohgYvF2cfC3rrPbMXwcNTFcBZw77rFBd8gKHtFp6vErJLVhzuPfH++cGU/bo
	 4ZgmaOcB39BXYiztO6QRDx0wSs7qm6b08SHQg8G92PZDNkx/RVxahoO5R1z50Uy7SXnu0
	 S2tdddWBDmD6zCrIhGwUh74xhfDM7yXcmf/SaPMSxTKANc6uFpSaFVFn/41wl1LAuJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lo3u24T0BYjQ5YV3ZZ0y9Wdp+CZmV8pdzNGJRQ6g8BA=;
	b=kEyvd0N15lynJ3erD/8n86NVafGpTGDSSK/H0zgGb18M/wPtFd9iOxpn1H9IAhUo7WZ2
	 TuSHvlSXJ4IXgczcJGjbB4g+hkB+Dy6UE6YTnrw4aqceg8Ne6HKk4NAPsraXpRomyv1D5
	 k+Do1TTnSpGov8fuuaDtwOQ9t1XbJCE9/m4X5dMqEYSJXpCZ7dq16CA1qLBErhYorGAcG
	 /vOTDbCFiVyP6w1GIugc2UbmAyY9y9ZU4pd7GWHBmVMPL53i1ZAHo1h91JVX22ajx0t7w
	 pchAlSRORibgH1UfZJ4SwCQE42rJJhEy2gUgGRSIAB8NF8CTUvImRb9DrJCSK/st+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="ePpv/efQ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F58E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F58E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ePpv/efQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0F8D61476;
	Tue,  8 Dec 2026 08:37:59 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BA6433F86F;
	Tue,  8 Dec 2026 08:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747881; bh=PeuOCDHktqS1qXG8/VD6byWvSDOyvYSeAwFJc82k7Wc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ePpv/efQeZkaOMcRczLE+sToixAtsS3Q9tzmyT8HM+icHY+7ooeFAX2xLSIuZLEbp
	 wcTkTlhj7+ELSX36E2AzMg1DxS5pyVNzLSSTGhrPC50cf1CAgiOrtORXUM4XjJfQOK
	 ZsV4zoSu8Bdyn21j2T09tFJa3LRGjgsG563zZTCU=
Message-ID: <f39fb59a-b442-4154-b901-518968d6df73@arm.com>
Date: Tue, 8 Dec 2026 16:37:59 +0000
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
Subject: Re: [PATCH] arm_mpam: avoid hour-long timeout on invalid ACPI table
 entry
To: Andre Przywara <andre.przywara@arm.com>, James Morse <james.morse@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
 Fenghua Yu <fenghuay@nvidia.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261102112748.3458012-1-andre.przywara@arm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261102112748.3458012-1-andre.przywara@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andre,

On 02/11/2026 11:27, Andre Przywara wrote:
> The ACPI PCCT table contains a "nominal latency" field for the expected
> maximum time it takes to handle a command in the PCC mailbox.
> The generic ACPI code reads this value, but leaves the handling to the
> protocol users.
> 
> For MPAM-Fb based MSC signalling, we use a value derived from that number
> as the mailbox timeout. However if the ACPI table leaves this entry at 0,
> the mailbox timeout code interprets this as "forever", and waits for one
> hour.
> 
> Avoid that lengthy timeout and just add one microsecond to the read value,
> to come up with a non-zero result in any case.
> 
> Found by Sashiko.
> 
> Fixes: cb351e3f304b ("arm_mpam: detect and enable MPAM-Fb PCC support")
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

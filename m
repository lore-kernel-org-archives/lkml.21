Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424050;
	b=oVmhO4pYFu9zJlnqp3RG48VbgFHQpAb1j5TR/ApfncCiIIi6qy+PnGg3cCR0DrQoMB+K
	 I1Vwh7fIWFxg1UCZvYN+wuA/3m4jKb1mghi19y+OuQLWxRTJcc8PNyXH0aljy8C+efq1A
	 EdvvKc0cdu+0k1ppkRk4jHwNJriGFY9f04Kfgu8uwS3cQkN1LslDBPrHYOalssp9iKq2H
	 JeqM+2BtkpSsl5fmCEtnpG6JbxsG/n8lsgd4jXVymaD7jwMA26UmjrsDqtRPtCEqqoinC
	 Eccb4rrrSXgLPnA75RT031k+zhjO4eLro/jXWFqD4LX9SN2zFbLgdRT7KU7r0CvD14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424050;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=khh1XN3+YjtU/6fcf7K+yhLEbfKu4Q4PL56g5Earmg8=;
	b=hIKzrYtLahoEX1T3MkMvyhU4QbSBG/Q5hNPDubUy/qMs6hIm7hzeBkyIOVXhqwkrhyV5
	 F5Jk3lrKzKz4w9nr/+8Gb4w0MdRJmB0uypPZWW8Hx7yAYp7IvTKzNPQJAjmGY5sLoD3El
	 IZkB8BycfHKkcATCKmU5yLt2zyXZaPZOT40F3g7oKnSY5bcBmOw0N7LqLQbT0ZehQcQv9
	 abaxk2M2NxfJxtRRWwHOxGlqOC7QVwG/v8zhFWXUh3b17i7EHiO/hD4X0VEa0aY4sQHkJ
	 B0V1F5xGJUmm9UWe9XdATPHM2qcjUiMfUXv5GdCgzKrlNYTj+e77QSS8XjSf3aODgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PfBARRap;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7D57606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PfBARRap
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 361AA143D;
	Wed, 16 Dec 2026 04:27:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 75B6A3F628;
	Wed, 16 Dec 2026 04:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797424048; bh=vN2+TlSA6Or1nKB6wIaPuJuu2jhDkMl+1CXL7GPTWdY=;
	h=Date:From:To:Subject:References:In-Reply-To:From;
	b=PfBARRapw/hJKgnqYfFmjA21QGeDFxlFESKlN3qztDuadFl67moRSUjWq+lG0nhpc
	 UJTH3BKEjKm1lIxlq9Dl/OqIPgbgH8Me0WMtqALtmO4hfGoASnVS2NhaFFceWuvcKc
	 XjaLriA6iH8WkFKFtBGbrliJ/ZTn9QrVi71OtYuQ=
Date: Wed, 16 Dec 2026 12:27:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v2 22/23] coresight: trbe: Restart trace source for
 stopped buffers
Message-ID: <20261216122726.GK7232@e132581.arm.com>
References: <20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com>
 <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
 <257ac5b4-f996-45d6-8d7b-3fbc989c1e86@arm.com>
 <20261201125208.GR861809@e132581.arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201125208.GR861809@e132581.arm.com>

> On Tue, Dec 01, 2026 at 12:14:44PM +0000, Suzuki K Poulose wrote:

> > I would rather do it properly with the etmv4 driver code refactoring.
> 
> Sure, I'll look into refactoring the core and driver for a cleaner
> solution.

Just a heads-up: I’ll leave this patch and the next one (patch 23)
out of the series.

The idea is to reuse coresight_pause_source() and
coresight_resume_source(), but that requires broader refactoring to fix
a race between the TRBE interrupt handler and AUX operations in NMI.
I’ll combine these two patches with the serialisation patches from [1]
and send them as a separate series for review.

Thanks,
Leo

[1] https://lore.kernel.org/linux-arm-kernel/20260915-arm_cs_support_aux_sample-v1-12-35cf6f297d20@arm.com/

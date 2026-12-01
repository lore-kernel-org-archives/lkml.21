Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126803;
	b=WtfF5m7NAJLIxUnwKNJeWyaBaj/VMQ4MJQlLdGltY4yYHPe7XCf5Rh1aCb/FsT2A7Lgd
	 DVwOwYtag+F6nSqdKcEaIjVc6EMk966N1/C6os6ytoKkZ5BghpCRXBC/hLcbH+S2ExaMp
	 367cuikTTeBR8Yf4GMPAmIfSD4QipTOgWLKc8hPv7KbD3c+mhF1j9fvy9NhAyXnHVqzBj
	 Q/giBZMCyCzgIGwy/+JpmiMdObl1rVYGVgv2KrwAYf22TZLQWpKmfSUHIFIt/Htz3w8DC
	 LETGc3YVZmWbAjVc08s5MI5SxYzyx88NcyVc2XasMEzsy89RUjQS+MEqvbRv3R8LUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126803;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uQO/fFUa3xMzGO3QFwFWkuqknmSyoeHZTLDJFl5nrCk=;
	b=vqZwvGJQk0AkmFFa4El4CxBtMuS9BQFQ6+1YQ0IGfXAt6Cfzh9BvUuaAiFp8L2LuArwj
	 6jRsx2ifPgOXBXMrLzi5iiqOi//I6O+WqQQNdeSN4t2uHYIvXOHSDAOo7cp1KeVfaoYy+
	 rPquJYaf1hWLYh6Fyna5+pJy/OLIRuxOQjpxcfbG+vOW0EoF0vdBwP0+b3uqYuQQXIgpe
	 zQuUW/4C4iW5ANUzXq97lOxwyU2QE9XrsVdVVAFCPw6S2j+/VTq2xuo0wX9bCWoYbcKjR
	 0dz/B2WhQjGFiyyGstJZMjq33jGzI6ab2lbunjwK4535US1IGYmiOxGLgmpWq5Upj0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NzHVEdlo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59B9A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NzHVEdlo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7B9C1570;
	Tue,  1 Dec 2026 04:06:39 -0800 (PST)
Received: from [10.2.197.99] (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF4813F86F;
	Tue,  1 Dec 2026 04:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796126802; bh=yYTuYVMhjMcbtBBiXvgff8/l7GWkqDsyJCGBpRdBRiU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NzHVEdlo1zG8q1RVWHdD/AGK1a3e0NOeN++bPMFxvBpCkIUXS9IK9ALfco4gpjsN9
	 zs42uhohH9lDKSAkixPuU2bs1K5zwj4NRFlE9MBscnOV+cgyliaN4siL5/dSgoWT/J
	 iw9lVCUeJxrXscs3TmrNZBeLKF7ez3n6cl1ScWHw=
Message-ID: <b8465bb2-558d-4490-9a54-392867e08745@arm.com>
Date: Tue, 1 Dec 2026 12:06:39 +0000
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
Subject: Re: [PATCH v2 18/23] coresight: trbe: Keep the perf handle in per-CPU
 data
To: Leo Yan <leo.yan@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>,
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com>
 <20261016-trbe_enable_disable_irq_handle_refactor-v2-18-3f57cf3199b1@arm.com>
Content-Language: en-US
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261016-trbe_enable_disable_irq_handle_refactor-v2-18-3f57cf3199b1@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/10/2026 17:55, Leo Yan wrote:
> Arm SPE owns a per-CPU perf output handle for the PMU lifetime. TRBE
> instead receives a handle from CoreSight when enabling its sink.
> 
> Store that session handle in trbe_cpudata instead of a separate per-CPU
> pointer array, and pass the CPU data as the per-CPU IRQ context. Use this
> context directly for overflow and spurious interrupt handling so local
> hardware control does not depend on the current AUX buffer configuration.
> 
> Allocate the CPU data before registering the IRQ and free it after
> releasing the IRQ, keeping the IRQ context valid throughout registration.
> 
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>   drivers/hwtracing/coresight/coresight-trbe.c | 44 ++++++++++++----------------
>   1 file changed, 19 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
> index 9a469c8009ce8a8a8b804c2b63a68e741f1dceaa..2328aab0a084a0ac123e950f846f404d120ec2c0 100644
> --- a/drivers/hwtracing/coresight/coresight-trbe.c
> +++ b/drivers/hwtracing/coresight/coresight-trbe.c
> @@ -139,6 +139,7 @@ struct trbe_save_state {
>    * @cpu			- CPU this TRBE belongs to.
>    * @mode		- Mode of current operation. (perf/disabled)
>    * @buf			- Buffer configuration retained for the enabled session.
> + * @handle		- Perf output handle from successful enable until disable.
>    * @drvdata		- TRBE specific drvdata
>    * @errata		- Bit map for the errata on this TRBE.
>    */
> @@ -149,6 +150,7 @@ struct trbe_cpudata {
>   	int cpu;
>   	enum cs_mode mode;
>   	struct trbe_buf *buf;
> +	struct perf_output_handle *handle;
>   	struct trbe_drvdata *drvdata;
>   	struct trbe_save_state save_state;
>   	DECLARE_BITMAP(errata, TRBE_ERRATA_MAX);
> @@ -156,7 +158,6 @@ struct trbe_cpudata {
>   
>   struct trbe_drvdata {
>   	struct trbe_cpudata __percpu *cpudata;
> -	struct perf_output_handle * __percpu *handle;
>   	struct hlist_node hotplug_node;
>   	int irq;
>   	cpumask_t supported_cpus;
> @@ -1091,7 +1092,7 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
>   		return ret;
>   	}
>   
> -	*this_cpu_ptr(drvdata->handle) = handle;
> +	cpudata->handle = handle;
>   	cpudata->buf = buf;
>   	cpudata->mode = mode;
>   	return 0;
> @@ -1112,16 +1113,15 @@ static int arm_trbe_disable(struct coresight_device *csdev)
>   	trbe_drain_and_disable_local(cpudata);
>   	clr_trbe_status();
>   
> -	*this_cpu_ptr(drvdata->handle) = NULL;
>   	buf->cpudata = NULL;
> +	cpudata->handle = NULL;
>   	cpudata->buf = NULL;
>   	cpudata->mode = CS_MODE_DISABLED;
>   	return 0;
>   }
>   
> -static void trbe_handle_spurious(struct perf_output_handle *handle)
> +static void trbe_handle_spurious(struct trbe_cpudata *cpudata)
>   {
> -	struct trbe_buf *buf = etm_perf_sink_config(handle);
>   	u64 trblimitr = read_sysreg_s(SYS_TRBLIMITR_EL1);
>   
>   	/*
> @@ -1129,11 +1129,12 @@ static void trbe_handle_spurious(struct perf_output_handle *handle)
>   	 * back without modifying the buffer parameters to
>   	 * retain the trace collected so far.
>   	 */
> -	set_trbe_enabled(buf->cpudata, trblimitr);
> +	set_trbe_enabled(cpudata, trblimitr);
>   }
>   
> -static int trbe_handle_overflow(struct perf_output_handle *handle)
> +static int trbe_handle_overflow(struct trbe_cpudata *cpudata)
>   {

Why are we changing this ? We have access to handle in the caller, and
we can simply pass it down ?

> +	struct perf_output_handle *handle = cpudata->handle;
>   	struct perf_event *event = handle->event;
>   	struct trbe_buf *buf = etm_perf_sink_config(handle);
>   	unsigned long size;
> @@ -1203,9 +1204,8 @@ static u64 cpu_prohibit_trace(void)
>   
>   static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
>   {
> -	struct perf_output_handle **handle_ptr = dev;
> -	struct perf_output_handle *handle = *handle_ptr;
> -	struct trbe_buf *buf;
> +	struct trbe_cpudata *cpudata = dev;
> +	struct perf_output_handle *handle = cpudata->handle;
>   	enum trbe_fault_action act;
>   	u64 status;
>   	bool truncated = false;
> @@ -1232,18 +1232,17 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
>   	 * Ensure the trace is visible to the CPUs and
>   	 * any external aborts have been resolved.
>   	 */
> -	buf = etm_perf_sink_config(handle);
> -	trbe_drain_and_disable_local(buf->cpudata);
> +	trbe_drain_and_disable_local(cpudata);
>   	clr_trbe_irq();
>   	isb();
>   
>   	act = trbe_get_fault_act(handle, status);
>   	switch (act) {
>   	case TRBE_FAULT_ACT_WRAP:
> -		truncated = !!trbe_handle_overflow(handle);
> +		truncated = !!trbe_handle_overflow(cpudata);

Why are we changing this ?

>   		break;
>   	case TRBE_FAULT_ACT_SPURIOUS:
> -		trbe_handle_spurious(handle);
> +		trbe_handle_spurious(cpudata);

Same as above ?

Rest looks fine by me

Suzuki



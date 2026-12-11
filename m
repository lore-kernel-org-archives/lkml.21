Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014489;
	b=XjEXCeEbykUdTMEHPwRdxR3Mcv6aavl+ev9JmbwjXQRugFx2NmdVSdLfvcYBt+yxjkTG
	 0Dj4rQ/BCkX30b2eyaDomiBiaF+Qa8onQ8b60SF8RToSrOOQnjGzq8i9kV+FokznT00sp
	 IQx9PLgvQY6gLamtV4vAUatkBT2LmQT2aJuwqV6mWNEFoDWmQHfoSkdso2Mr/HZLzblBY
	 Y1DNwO9QWQccEwdrNOGJYEA7wZomcKROpDh04njN9Qf3xxqHzSJ1IfXKAuauxGUglpFoq
	 QDqnFCNyoc8pD1CiCCKvjQiqiZg4QjJn/zL6xHnEtTWgdaj5V12/TIl4JIXPq1G31vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
	b=YREqavlqBbHLRRDX3EFSZ4VctFAmhv0WuKvAQEGIhVupZl/wfxyNd3ykiRiD86MuIo+Z
	 nOP3X6R/1eCMjNf/BezXnZ5DpSDwsSxmMwxLESInkxUr0Q03MtCdmrCUMcMYi3vYNLH/2
	 BEuj9JCnq0RjbkAUzWfTxtv/yqUUSi7ysqqS5Fv146qgS1bWdR7unCcke0403tu5Bm085
	 P+6+qi3PrJ3bcbb8wfCqX6J6PAAgEUcP9ZNJb0DPdhcck+qXC+2LDtv/3Y0PcEw3k0K21
	 cjaGduEI8pTEvebAUmy7RkmDwrZRRkRsF4ffMOUjNE6XISFIcF/mRwv7a99+GEXyphQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CD4606A692
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CD4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8629ef48703so669520a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014487; x=1797619287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=YUyVFdA14TGjgNeXcHyPCwqDKbKitvQ96hKCqU7z23Qzgw1z9txioNX+orPdvuI09a
         HqFy010ndsTZRhASoczbgXL/qqL41FyIVUtP0bm3yM2LCgKCMlFj9m0d21DCrwtgUiG8
         BeZ6H3w23ZIa/nZifeFKxzXFeO98aWwcbcIhpGhIL1l4ZxA+VM/DGT/ewoOkfC6WpkH6
         EsR2lqTN+TdYyEt6YoXprJuV+OnoHQRw61gRjfPZ9e+QZtIE8igtD7KzUvHc4IqWG4RS
         UzTxBqkPxg6lB3bS5q/2t4aqp7THYDhKkKcSLVBI/1ypLs0ud/5Y+SZQrsRnoLeYShA4
         emNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014487; x=1797619287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=UwiFcKXWfCd8BtYfOgPaknCubvslclBh7+HW2S6JJi+91Qdz8+wYTGRLoxsvZ2f7sh
         y5l2kBp0KkkKNpeupNaDy8FMGEYxhcVyITUZefIPI7A8AsqpN1uXkU9os0JjzFcsdE1X
         C5vzvAXNbvcah1PMd2b9SvDUpdEGi0u5Bcf3JYTchko8VDFug10b7TJwPaR925nLbn6f
         Y7CfWAInEC781SJoQe5NY06PJrOPmeg3YOQq3pZRAHr4hm8uswoQK56ili2eCTSylxSw
         L1HmSuPj11qZsGP5XqzXakHVYiDl6UCOiyYlLrSmyxnIms15qBeDrQ6bo1w3NkNW0sFU
         gpGA==
X-Forwarded-Encrypted: i=1; AL+hErHHXlA1eWaYGett8UQXByGRiVMMp8gi+I4lSwukBu86YVMk93lJkSGQaHBiaMLmiYobCCEfSCqLmIBmVN0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sssz9lmk7e+y6J+yenoj+Ge0Wkl0/PVDrsKH+mX5uQedVTn9Q
	zDsNjRCPksWBnYhQg6nBbwhVs5qnNL0DqxmWVHdet/5TX4nstIIYXFq2/U/7Fy0JkWM=
X-Gm-Gg: AZFdTZc38ZluV6dMH4oyHJ7ArDgmrMygJTeoVgCO0nRGIZmtkmrbXXFMXUHPANTTU91
	SROCIeTGn7JCtDOuDu4dw3c0Eb/6l+YjXAmJo8F1uu7YJXGkrrUrQuQZQtWbAhvqoDgB/1ILm5n
	1Z91PVqigSJ4/bJilTEpJzop4lIBwh9+JxZe1BhwByCjFQOCRJRHergvt1cvOF6MJWpoTXCpuey
	vVIxy5QQvIgJRgLF4o9ZDWniOTPPDrRRvcOih8ycmjEPahE9N92+T09lfwApeQHVfM7e/+KJ4Jy
	7K8oao8GfmnhjGQg9U7+3lDLx1W4GUw8ZVBRaqr3xYlbbqy2/qApzGuXQOT3H6LbiAxk/YzbhN+
	Zc9ew422o18KlGJhX/mHH8CMeSR0DxA+0VnVU7TW7T8PloaHOLTp9xKD4DlNxOOqndR0uTELry7
	v/W3xWYjDP5p7FjD2hEoPwj4C4+TsEQ9ujf7MDecmeDXlinX5eCYZzn9AHW852ZNZEdV9aRcJM7
	bEFHa6kO5iXzxY1nRT8galBU9YtBuPY8N8J76MMbDds30n3nmYoi5ZDAOyt2n6w/MiAnez1mpnn
	+7GzSQn5HvxgnaOnD/go3uPWyv3BBw5Q
X-Received: by 2002:a05:6830:2308:b0:862:b3fd:327f with SMTP id 46e09a7af769-8645bf3908amr3850484a34.19.1797014487060;
        Fri, 11 Dec 2026 10:41:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:26 -0800 (PST)
Message-ID: <ca526bf7-7866-4875-b471-5656da500caf@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:25 -0600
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
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.960086988@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.960086988@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Demultiplexing interrupt domains are common and come with a boatload of
> pitfalls. Debating those during review over and over is cumbersome and
> tiring.
> 
> Add documentation, which describes the driver requirements and related
> issues.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: linux-doc@vger.kernel.org

I have just a few small comments here.	-Alex

> ---
>   Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++++
>   Documentation/core-api/irq/index.rst          |    1
>   Documentation/core-api/irq/irq-domain.rst     |    2
>   3 files changed, 370 insertions(+)
> 
> --- /dev/null
> +++ b/Documentation/core-api/irq/demultiplexing.rst
> @@ -0,0 +1,367 @@
> +==============================
> +Interrupt demultiplex handlers
> +==============================
> +
> +A common scheme in hardware is to use multiplexing interrupt chips which
> +combine multiple input interrupts into one output interrupt, which is
> +connected to a CPU interrupt or sends a Message Signalled Interrupt.
> +
> +The output interrupt is handled by a demultiplexing handler with the
> +following properties:
> +
> +1) Handles the appropriate flow for the output interrupt, i.e. level, edge,
> +   eoi...
> +
> +2) Reads a status register from the interrupt chip to retrieve the active
> +   interrupt sources.
> +
> +3) Invokes the interrupt handlers for each active source.
> +
> +4) Handles spurious interrupts on a source when there is no mapping
> +   for it.
> +
> +Demultiplexing interrupt domains are disconnected from the hierarchy of
> +interrupt domains. They have no parent domain and the demultiplexing
> +handler is requested through the normal mapping mechanisms from another
> +domain.

. . .

> +Storing the domain pointer at this point in the domain specific data and
> +handing this data to request_irq() is safe because:
> +
> +1) The domain is set up and fully functional
> +
> +2) If request_irq() fails, the interrupt handler has not been installed
> +   so the domain specific data is nowhere used and visible.
> +
> +   As a consequence the domain will not be published so no drivers can
> +   allocate interrupts from it.
> +
> +exit() ensures that the domain specific data pointer, which contains a
> +pointer to the demultiplex domain is not longer in use and visible::
> +
> +  static int domain_init(struct irq_domain *domain)

s/domain_init/domain_exit/

> +  {
> +  	struct domain_data *d = domain->host_data;
> +
> +	free_irq(d->irq, d);
> +  }
> +
> +So after that point nothing can reach the demultiplex handler anymore and
> +the domain and it's resources can be safely torn down.

Should you describe the (new in this series) ability to
provide the address of their &domain_data->domain in the
store_domain field of the irq_domain_chip_generic_info
structure?

(I'm leaving this comment, but I see that patch 4 adds
a description of this.  Maybe a reference to that here
would be helpful?)

. . .

> +The second issue is that chained handlers violate the guarantee of the
> +interrupt core code that low level chip callbacks are serialized by the
> +core via the interrupt descriptor lock::
> +
> +  CPU0                                CPU1
> +  domain_remove()
> +    domain->exit()                    interrupt()
> +      set_chained_handler()		desc = resolve_desc(irq);
> +        lock(desc)			desc->handler(desc)
> +      					  handler()
> +        if (!handler)			    chip = get_chip(desc);
> +          chip->mask()                        chained_enter()
> +	  chip->ack()                         chip->ack()
> +
> +That might not be a problem for a particular chip, but there are interrupt
> +chips which rely on the core synchronization completely.
> +
> +Spurious interrupts are a reality. Firmware and especially virtualization
> +are very helpful to introduce large enough delays at the right place to
> +make it happen. It's just a matter of propability, which means at scale

s/propability/probability/

> +it's guaranteed to cause failures which are impossible to debug.
> +
> +.. _demultiplex_handler_selection:
> +
> +Demultiplex handler selection
> +-----------------------------
> +
> +Chained handlers had been introduced to handle non-removable demultiplex
> +chips with a mimimal overhead by avoiding locking, state tracking and
> +sanity checks which the regular flow handlers provide.
> +
> +That argument might have been true back then when the concept was
> +introduced in the days of UP systems running at 50MHz, but with modern
> +machines that argument is flawed.
> +
> +Locking a mostly uncontended lock and doing a few state checks in memory is
> +not necessarily measurable slower than avoiding it. The MMIO access to ACK

s/measurable/measurably/

> +or EOI the underlying demultiplex interrupt have the same penalty as with
> +regular flow handlers. Especially when the demultiplex handler requires to
> +access slow off-CPU registers to determine the active interrupt sources
> +then the "overhead" of regular handler vanishes in the noise.
> +
> +New drivers which use chained handlers must provide compelling arguments
> +why the chained handler is safe and actually superior under a real world
> +workload and why the downsides described above do not matter.
> +
> +For modular drivers which can tear them down, there is no argument that
> +they are safe as discussed above.
> +
> +Using a regular interrupt handler is the safe and future proof choice and
> +provides better control and configurability.
> +
> +Safe usage of chained handlers
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +Chained handlers are relatively safe to use in architecture specific low
> +level entry code for dispatching if the underlying CPU interrupt which
> +triggers the handler is guaranteed to be affine to only one CPU for the
> +life time of the system unless the handler and the related interrupt chip
> +callbacks irq_ack() and irq_eoi() are re-entrancy safe.
> +
> +For modular drivers which tear down the chained handler there is no safe
> +usage due to the lack of synchronization.
> +
> +Generic device drivers which cannot rely on SoC specific knowledge are not
> +candidates for safe usage of chained handlers either.
> +
> +The general advice is to avoid them whenever possible.
> +
> +
> +Interrupt demultiplex affinity management
> +=========================================
> +
> +Historically the demultiplexed interrupts were affine to the underlying
> +interrupt which causes the demultiplex handler to be invoked.
> +
> +Since Linux 7.0 the kernel provides a mechanism to redirect demultiplex
> +handlers through irq_work if their affinity mask does not contain the CPU
> +on which the demultiplex handler runs.
> +
> +That has a few implications how interrupts which feed into into the
> +multiplexer have to be treated because contrary to local execution the
> +redirected interrupts run asynchronously.
> +
> +The redirection enabled handling has this flow starting in the demultiplex
> +handler::
> +
> +	active = readl(d->cause_reg);
> +	...
> +	for_each_set_bit(bit, active, ....) {

s/active/&active/

> +		generic_handle_demux_domain_irq(d->domain, bit)
> +		   ...
> +		   if (demux_redirect_remote(desc))
> +		   	return;
> +	           handle_irq_desc(desc);
. . .

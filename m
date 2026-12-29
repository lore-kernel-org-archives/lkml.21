Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574373;
	b=pfYd1wyR0wbkLuagfuyl3Dni/NtnK+6hDL5FGL6T/NlAh2OfvwR/HGrZjSOfRbY5Wk3N
	 nGEQrerbNa7E6B5eTVHJaEMwx5m2eeBlRDX4VIbWSRo5SanrExrlWLcyI1p5Bf9shu0SJ
	 YY7+vMq9Ect3fRKye5esmgrYP9i3pjsh3+NYHyJkP9laNrPdODNuSP5WppWf5EeTmbgWx
	 R26g0AJdoWdS9YF7KBOJRXfQCXaQtMnXFgzYaHiAs5qmCl/qzNNQe9F0xhYieg2lFGxdn
	 1eBM4gUBGg6zS5Etd1AgQYtr0lzVbzBUNBiw0gKOxHgdWIZTKZLm+5Cwe5lpWbtHoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Q5BOhaKvEAGALFGgi/l7lm/Hwrkw2Gft+3IjBZOaquc=;
	b=PR1IQKOvcbvd76AZ6pL6CDqtO7IfvYoHXCcno4Y22bupHbR2EmcMvFw2rY9gSwd41nFt
	 w2ZiED1jfExCaOlRCgOenwdhseWL+qrIibYxP1uYKhSRVg6n5ui2y+drK/frQX8E8ETam
	 Y828ubQIHA9vYNSiqoKH91SNM+Qz5CQUJfB1dyN4RxpNsc8pfaNtTVvXDSTE+R1sWaFcT
	 B0WqK8eYHwc1SYnx085RvSuaUo9DjimpXKqkvkQe4Hfx6fk402TB1m4FfvOVP7daVhzjF
	 gjupVh7lXMjdwIwkSXstJzwtRvHC0yQ2z6tHMccAUTz0NUvahvRFvrBWSJSRtXjqCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIm8HHZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA53606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIm8HHZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4A01F000DB;
	Tue, 29 Dec 2026 19:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574373;
	bh=Q5BOhaKvEAGALFGgi/l7lm/Hwrkw2Gft+3IjBZOaquc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jIm8HHZN80LSN9jbaj7nKt4DFvN3Calrt1mq6LdxqNWKDgoMOIvD8GvQIj6LC0W7A
	 eRjMvhC2uhpiv8YXKBigFjZQ4aVr7Bc2ZxBPjbl3cxe1TM/QGURQwZzSoi5z0WDTqT
	 AXUxo1caahtA8UkgfhbTHCQLKsXczlhlFz5Cm2RYm0KpSd8rn7WSLzPMq877PIqf+9
	 q3YMQjHdL0y/39ZIXqYx2+kSmQz7ZOkM+xvr31eCJm9rS/fIBKCmfj+6JNrs+Ppm+I
	 2KDpB7uwiwu6KkyrbIsxmMrRJ2qFpCDkIPWfgq3+w2e1QfbYGfENy+pecT6U0lsOY1
	 8/UEicnj6u+Xg==
Date: Tue, 29 Dec 2026 11:59:32 -0800
From: Drew Fustini <fustini@kernel.org>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, Tony Luck <tony.luck@intel.com>,
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
	Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@linutronix.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <azQRJNTcaKF-BTBe@thelio>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
 <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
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
In-Reply-To: <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>

On Mon, Dec 07, 2026 at 07:43:32PM -0800, Reinette Chatre wrote:
> On 12/1/26 4:16 AM, Chen Yu wrote:
> > [Open2]:
> > 
> > Besides, if I understand correctly, the comparison between multiple controls
> > comes down to this check:
> > verify that user_min <= hw_max && user_max >= hw_min.
> > 
> > Intel region-aware MBA requires this sanity check, but MPAM might not. As Ben
> > mentioned: "The MPAM hardware configuration is still well-defined if
> > MIN is greater than MAX". So we can implement this check in the arch driver.
> > 
> > Can we say that min/max comparisons only happen between native controls? Since
> > the legacy control does not currently support min or max, would every new
> > control be a native control?
> 
> Whether a comparison is between native controls is independent from whether
> it is the architecture doing the comparison as you demonstrate below.
> 
> > 
> > If that assumption holds, the validation could introduce
> > resctrl_arch_valid_range_bw(r, ctrl, bw) and call it from bw_validate().
> > If the values are invalid, then it will be discarded from the staged_buffer
> > and not reach the hardware update. I'm thinking of something like below: 
> > 
> > bool resctrl_arch_valid_range_bw(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
> > 				 u32 bw)
> > {
> > 	struct resctrl_hw_ctrl *hw_ctrl = resctrl_to_arch_ctrl(ctrl);
> > 
> > 	if (!hw_ctrl->valid_range)
> > 		return true;
> > 
> > 	return hw_ctrl->valid_range(r, ctrl, bw);
> > }
> > 
> > hw_ctrl->valid_range = erdt_valid_range;
> > 
> > erdt_valid_range()
> > {
> > 	/* Do the ERDT-specific min/max/opt sanity check. */
> > }
> As mentioned in the final remaining open listed in the cover letter I also
> believe that this is a check that should be done by the architecture and
> your implementation confirms this. The concern I highlighted there is that
> resctrl filesystem thus cannot guarantee a consistent interface to the user
> here. For example, MPAM may return "success" when MIN is larger than MAX while
> x86 returns a failure.
> 
> Reinette

For a CBQRI bandwidth controller, the reserved blocks of all groups
can't add up to more than MRBWB (max reserved blocks), so a write that
is in range can fail. This is from the prototype in my recent reply to
the cover letter:

  # mkdir g1
  # cat info/MB_NODE/schemata/MB_NODE_MIN/max
  0=819;1=819
  # echo "MB_NODE_MIN:0=100" > g1/schemata
  sh: write error: Invalid argument
  # cat info/last_cmd_status
  ok

The driver checks the sum when it applies the value and can only print
the reason to the kernel log. For the proposed hook, the driver would
also need the domain and the closid. And I think it would help if the
arch could report the reason in last_cmd_status.

Thanks,
Drew

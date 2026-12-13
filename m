Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124245;
	b=j729Nk6FfkEhUFRwKeLb7cPxS4LiaFoelGCWo9xTpSqgm3eMKwtLNWzEaT2EXdAXqs/N
	 06TE7BJTFQJYDmyvW6634Rp60QsV78Pl5x/XGZeAtYHu3dIUxqSx2mxOwaDLe4oAtAoE1
	 7IOD8N5BgukpDvAXkkyPx3m1ou0nnXCe1yTS+pCH9d1a8UTwV/21c3pQnC9UOG/lqWRAQ
	 +6uOdTbF0h49Qu6ipXhcdJgyUh3KyuGohfk6NS/Lsamm1R2y8GQpZBJWhnvKOvpwUhKiy
	 gEOQHArPSe8NCaAJnVKQ4q9JKUqll5zW4ft/MxuAHfZlmTQP83lniUlPQYNmXifxv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124245;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LvGHHCM2V/HHcW/4XmAZD0CtUBjwLf2rwP6di25PZKY=;
	b=IIP8E8LJi/ZSgc5YH2drvaSsQ/sLrLaxAy39wbkYMKd9CdbaKDBnHdQSON9p6VcX0p64
	 JEO+3bq7C1oAnWfO0h3A9PHvvbVr4mQlNXQd232u3bepw+0FJIkbOjGzQi+2T0rv1eU/S
	 J10G+4UVdOEfmsDWY3DmTj/TIzJKlU8vnocAo0ANta/XRFlfESss8gE/Eh0aD2O0+XMVi
	 RXczXxtB+wSp+dM8tczyhk5CGJqt4KvHI58K3hnkCpHkdKoNhkpbpcuPIk3TUC+N+Hgjb
	 CpcvCRwqWucCKPkpLuwuTZWlPttc6kGeIi5yoHOtRbJWo7rDxn0NwIwqohHBtBpvTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoButX6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA686606A31A;
	Sun, 13 Dec 2026 01:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoButX6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503BD1F00936;
	Sun, 13 Dec 2026 01:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124245;
	bh=LvGHHCM2V/HHcW/4XmAZD0CtUBjwLf2rwP6di25PZKY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IoButX6rZ9ypOb//kImToLfbQzaW/qm/aJu9pPlEhJeiqM2pePIVxvui9AOeu2EzT
	 wBPcbC5Oin1H59WFzbOGyPM7gXwA6hvxyR96s6O7KOV/XNLoifXgiJthrtbZFsJyel
	 6z6Q12qpiUQrOLuZ6CxvUGii3tbMg9rByypvJaytT0ZqEDAPgs9KUz3ehBXRsPIF/W
	 kAx1SHCHGUnCJy3Nqj9JriOVtHKQuYKvC1ASZNo1/LTSDRHEkL3YIFp5aTOYLvzOLt
	 Xmj0vKE+DUhq2Q5RZbsA7HuUh/OJq/x0DP4dd9fpuBNkpTIUe59Qlys8oRmf9o2hAF
	 DKDjvc+cJOkgw==
Subject: Re: [PATCH net-next v18 01/13] dpll: omit pin phase attributes the
 driver has no value for
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:43 +0000
Message-ID: <179712424376.3136.8343441166266380413@kernel.org>
In-Reply-To: <20261211224841.8862-2-arouhi@sitime.com>
References: <20261211224841.8862-2-arouhi@sitime.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds a uAPI rule in dpll.yaml, dpll.rst and the
  struct dpll_pin_ops comments.

--

dpll: omit pin phase attributes the driver has no value for

With this patch, phase_offset_get() and phase_adjust_get() can return
-ENODATA. The dpll core then leaves DPLL_A_PIN_PHASE_OFFSET and
DPLL_A_PIN_PHASE_ADJUST out of the pin message instead of failing the
dump, and a phase adjust set on such a pin skips the comparison with the
old value. The new behaviour is documented in dpll.rst, in struct
dpll_pin_ops and in the netlink spec.

> diff --git a/Documentation/netlink/specs/dpll.yaml b/Documentation/netlink/specs/dpll.yaml
> index 8fa789a502732..7d3dced30dd31 100644
> --- a/Documentation/netlink/specs/dpll.yaml
> +++ b/Documentation/netlink/specs/dpll.yaml
> @@ -456,9 +456,15 @@ attribute-sets:
>        -
>          name: phase-adjust
>          type: s32
> +        doc: |
> +          Configured phase adjustment of the pin, in picoseconds.
> +          Left out when the driver has no value for the pin.
>        -
>          name: phase-offset
>          type: s64
> +        doc: |
> +          Measured phase difference between the pin and the parent dpll
> +          device. Left out when the driver has no measurement for the pin.

[Severity: Medium]
Do the existing in-tree drivers follow this new rule? The core only
leaves the attribute out on -ENODATA. zl3073x and ice still return
success with a placeholder zero for inputs they don't measure, and this
patch doesn't change them.

In drivers/dpll/zl3073x/dpll.c:zl3073x_dpll_input_pin_phase_offset_get():

	if ((!zldpll->phase_monitor && ref_id != conn_id) ||
	    !zl3073x_ref_is_status_ok(ref)) {
		*phase_offset = 0;
		return 0;
	}

This matches the case in the commit message, "measures the phase offset
only on the input its PLL tracks".

In drivers/net/ethernet/intel/ice/ice_dpll.c:ice_dpll_phase_offset_get(),
an input that is not active, with phase_offset_monitor_period == 0, ends
up here:

	else
		*phase_offset = 0;
	mutex_unlock(&pf->dplls.lock);

	return 0;

For phase adjust, zl3073x_dpll_input_pin_phase_adjust_get()
sign-extends a phase_comp that can be 48 bits wide and then does this
without a range check:

	*phase_adjust = (s32)-phase_comp;

A delay outside the s32 range is truncated here rather than reported as
"no value", which is what the commit message describes for that case.

The spec now says the attribute is "Left out when the driver has no
measurement for the pin". Userspace written against it will read
DPLL_A_PIN_PHASE_OFFSET=0 from these drivers as a real measurement. That
is the problem the commit message points out: "a zero cannot be told
from a measurement".

Could the docs say instead that leaving the attribute out is optional,
and that a zero from some drivers may still mean "not measured"? The
other option is to convert zl3073x and ice to return -ENODATA. That
changes what those drivers expose through the uAPI, so it may need its
own justification.

The same rule appears in the dpll.rst additions and in the new comments
in struct dpll_pin_ops. In this series, the callbacks that return
-ENODATA are the sit9531x ones added by the later commits "dpll:
sit9531x: add support to get phase offset on the connected input" and
"dpll: sit9531x: add support to adjust output phase".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com

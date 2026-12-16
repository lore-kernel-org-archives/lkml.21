Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421924;
	b=SKtT0JbzeU/2YQkqf/8jWxAlbFTzLcnsmRczO9/ctIS2mv+uFyne6VUDr6fJurajjvaU
	 VumqiSvTIlojHpNH2V5OZSDldz8NnG0LXBnXqcHkhDLUZxSc+a5nOyk/owMPFcUsAbdyE
	 Fh+/CidoXDCd/Oih6lFq4B4+llNkxTPFBiaWuBZ9DGQUDLgfsia8QtQuLAijJHdXr6wFW
	 7p551fdBeZkCiUOGIWqMk3o8B0QKzqI4bHTxOLoqHNSwrD8YkVlXr/GVF1mnes7YM4Vuv
	 9zFB17Xs4gjHWZNZZ6CVbAf0TPy85dDVmDiEMEGCmbP388BNghJQ6pU55DBqFvFZqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421924;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XX1E7CvQXmC4WlHI2kvigSYV22QNAotGYlyuI0Vc9TA=;
	b=BgXJ432R0+rajbvlGuLn42O7UV4/PLoCAJnK1hw1c7RoWZLvkc8rlMmI4+SojvbLFXBA
	 eX1EcsNVPcn9ESbQ5KzMsp/4dhxqjlMikU1ZyiVTWnV77APiiLXB4dM+KuRo9vZey+K58
	 i3W6iLVqKZ/++VZXsJ/jKPcs8F2CCvX3EbUs3Tlh0smnzZ9CX4VCBweVDZpmSdfflq8uC
	 rRcxNDidPxYzpPtsyGL4v5mmhXodzcbsjb8+Jk1McOLdyOnNH10xs9eu3mPCurEiW4P/u
	 znXpd6qJ4qQ3r4R3mROdBzXCpMF2FxewLs06fGla6QLPrZhCxsecrmcdJkcQ19Nf+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH6X+KCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A9A606A31D;
	Wed, 16 Dec 2026 11:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SH6X+KCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DA71F00936;
	Wed, 16 Dec 2026 11:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421924;
	bh=XX1E7CvQXmC4WlHI2kvigSYV22QNAotGYlyuI0Vc9TA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SH6X+KCwc8+tgmxQPFZR2f2rSNYph6Z5kiPMKZLwKwEcqMFSGQqWbbEjYvvZlumFd
	 Ez1Za4JIdNTNdBCcnP7wc13s4Gc6csn+17R3kIeQr8fnhhq7HE3bRb2WoaJ0d9knJa
	 AH+9W40rglyTJjYzLOkI1NwqeAztGtpAUaoKxFuzk/s+5NysWLaPWBKTku0DKT8a5Y
	 RrTcJt3wT9bu/pOhSLxj+UHjbFvvNR+8yLw5AbKVT48jR6DQnRHCZqUmXWdYguPm7t
	 QZqzfEPZAJagI5QTPAUrNIsiUAhiJLYxYY+50S3kgJ3tr49ZgWpelIBFMecYdkGEB6
	 lPFMxLvQ7lS2g==
Subject: Re: [PATCH] net: pse-pd: do not re-enable the PI being disabled
From: netdev-bot+sashiko@kernel.org
To: daniel@makrotopia.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, chad@monroe.io,
 john@phrozen.org
Date: Wed, 16 Dec 2026 11:52:03 +0000
Message-ID: <179742192325.3136.16516908261951189350@kernel.org>
In-Reply-To: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
References: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The single-PI skip in _pse_pi_disable() does not protect PIs
  that are shed one after another in one budget sweep.
- [High] The skip argument only applies at one level of
  pse_pw_d_retry_power_delivery(), but the retry can call itself again…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the retry
  inside _pse_pi_disable() can enter power delivery a second time for…

--

net: pse-pd: do not re-enable the PI being disabled

Under software power control, _pse_pi_disable() retries power delivery
in the PI's power domain right after turning the PI off. This patch
passes the PI being disabled to pse_pw_d_retry_power_delivery() and
skips it, so that an admin disable or a disconnection does not power
the PI on again.

> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index a5e6d7b26b9fd..ae2fdb86d7f4e 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c

[ ... ]

> @@ -359,7 +361,7 @@ static void pse_pw_d_retry_power_delivery(struct pse_controller_dev *pcdev,
>  		int prio_max = pcdev->nr_lines;
>  		struct netlink_ext_ack extack;
>  
> -		if (pcdev->pi[i].pw_d != pw_d)
> +		if (pcdev->pi[i].pw_d != pw_d || &pcdev->pi[i] == skip)
>  			continue;

[Severity: High]
The skip only applies to this one invocation of the retry. Can a nested
retry still power on the PI that is being disabled?

pse_pi_disable(A)
  _pse_pi_disable(A)
    pse_pw_d_retry_power_delivery(skip=A)
      _pse_pi_delivery_power_sw_pw_ctrl(B)
        pse_pi_allocate_pw_budget_static_prio(B)
          pse_disable_pi_prio()
            pse_disable_pi_pol(C)
              _pse_pi_disable(C)
                pse_pw_d_retry_power_delivery(skip=C)

The nested retry does not skip A. A->admin_state_enabled is still 1,
because pse_pi_disable() clears it only after _pse_pi_disable() returns:

	ret = _pse_pi_disable(pcdev, id);
	if (!ret)
		pi->admin_state_enabled = 0;

A still has isr_pd_detected set and is off in hardware. As a result,
pse_pi_is_admin_enable_pending(A) returns true and A is powered again.

Here is an example with a 30W budget:

  A: prio 0, 15W, on
  B: prio 1, needs 25W, pending
  C: prio 2, 10W, on

1. Admin-disabling A frees 15W.
2. B's 25W request fails, so C is shed.
3. The nested retry enables A (15W).
4. B still fails, and the outer retry turns C back on.
5. pse_pi_disable() sets A->admin_state_enabled = 0, but A is still
   delivering power and still holds 15W of budget.

The disconnection path in pse_set_config_isr() looks the same.
isr_pd_detected is cleared only after _pse_pi_disable() returns:

		ret = _pse_pi_disable(pcdev, id);
		pcdev->pi[id].isr_pd_detected = false;

so a port with no PD attached can end up powered.

>  
>  		if (!pse_pi_is_admin_enable_pending(pcdev, i))

[ ... ]

> @@ -470,7 +472,8 @@ static int _pse_pi_disable(struct pse_controller_dev *pcdev, int id)
>  	pse_pi_deallocate_pw_budget(&pcdev->pi[id]);
>  
>  	if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[id].pw_d))
> -		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[id].pw_d);
> +		pse_pw_d_retry_power_delivery(pcdev, pcdev->pi[id].pw_d,
> +					      &pcdev->pi[id]);

[Severity: High]
Does skipping only the current PI cover the budget shedding path?
pse_disable_pi_prio() disables every hardware-enabled PI of a given
priority in a loop:

	for (i = 0; i < pcdev->nr_lines; i++) {
		...
		ret = pse_disable_pi_pol(pcdev, i);
		...
	}

Each pse_disable_pi_pol(X)->_pse_pi_disable(X) runs the retry with
skip=X. PIs shed earlier in the same sweep are still admin_state_enabled,
still have isr_pd_detected set, and are off in hardware. The retry powers
them back on and uses up the budget that was just freed for the
requester.

Here is an example with the static strategy and a 30W budget:

  b: index 0, prio 2, 15W, on
  a: index 1, prio 2, 15W, on
  c: prio 0, needs 30W

1. b is shed, and its retry changes nothing.
2. a is shed, and its retry (skip=a) turns b back on.
3. c's next regulator_request_power_budget() fails, so c gets -ERANGE.

The result is that the highest-priority port stays off while a
lowest-priority port is powered.

The ISR classification path has a further problem.
pse_set_config_isr() sets isr_pd_detected before calling
_pse_pi_delivery_power_sw_pw_ctrl(c). This means c is also pending in
each of these retries and is re-entered recursively. With the same
setup:

1. Shedding a re-enables b.
2. c recurses and sheds b, which re-enables a.
3. The cycle repeats.

If the driver's pi_get_admin_state reports enable and disable right
away, can this recursion keep going until the kernel stack overflows?

prio_max in pse_pw_d_retry_power_delivery() does not limit this. It is
declared inside the loop body, so it is reset on every iteration.

The commit message says:

  A later retry is stopped by a different check from the newly added one:
  the PI's admin_state_enabled flag, which is cleared under the same lock
  before any later retry can run. Hence the skip argument only has to
  cover the time inside _pse_pi_disable() before that flag is cleared.

On the shedding path no flag is ever cleared. The "later retry" can also
be the next _pse_pi_disable() in the same sweep.

Would it work better to skip the retry in _pse_pi_disable() on the
shedding path? The callers could then retry after they have updated
admin_state_enabled or isr_pd_detected.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can
this retry start power delivery a second time for the PI whose budget
request caused the shedding?

pse_set_config_isr()
  isr_pd_detected = true
  _pse_pi_delivery_power_sw_pw_ctrl(A)
    pse_pi_allocate_pw_budget_static_prio(A)
      pse_disable_pi_prio()
        pse_disable_pi_pol(B)
          _pse_pi_disable(B)
            pse_pw_d_retry_power_delivery(skip=B)
              _pse_pi_delivery_power_sw_pw_ctrl(A)

A is admin enabled, has a PD detected and is off in hardware. The nested
call therefore requests pw_req, sets pi->pw_allocated_mW = pw_req and
enables A.

Control then returns to the outer loop in
pse_pi_allocate_pw_budget_static_prio():

	while (regulator_request_power_budget(pi->pw_d->supply, pw_req) == -ERANGE) {
		...
	}

	pi->pw_allocated_mW = pw_req;

This loop requests the budget again without checking whether A was
already enabled. If the request succeeds, pw_allocated_mW is overwritten.
pse_pi_deallocate_pw_budget() frees only one pw_req, so is pw_req lost
from the regulator's pw_requested_mW for good?

Here is an example with a 45mW budget:

  B: prio 1, 30mW
  D: prio 0, 15mW
  A: prio 0, requests 15mW

1. B is shed.
2. The nested request succeeds (30mW used).
3. The outer request also succeeds (45mW used).

Powered ports only use 30mW, so 15mW stays lost until the driver is
reloaded.

If the second request fails instead, the outer loop sheds more PIs than
needed. It then returns -ERANGE even though A is already powered.

>  
>  	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel%40makrotopia.org

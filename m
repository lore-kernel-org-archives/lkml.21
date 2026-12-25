Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181892;
	b=xs4JnhmvpKBzjsyeASXXN6dWsioHcmdXZT29IbytBvkXBuQojs6ckf9ugUxPgOhwc03z
	 HeCVDz4VNWcAbBCUW79DardYHvYHPQAMsD+i9tlo9tOxvLigXKuW//cG/V82dAxpWECqv
	 Z+8IyyYQceQLZoTsqDYfA67iBV+tjLuzg5dhcmk6U/d7t+76/dop43aIPDX1gLwdmZh8X
	 ZtD9dnfhvjtNM4S6WiLBcUj1STbs0Fb5JvvlBtXqnJ3SuliRkMmEsh1nKqWrn+YZ3e0Ei
	 weo8qhHD2Xp80d9r5BiF/kG7pOv+fR+QcMiegYHt6q0YzEw9RpcAEBfHbnBoY32wqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181892;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rQWpRuT3mBbJmDpGt2cUhA6gc3/uD+1D4HTcbiuD1YM=;
	b=sJwnI/IO1wbesJmkIwa6KLtoP+PtluGi+AhYy4fegp0sRYVo9kUDC76DEBKcbgjfhri7
	 yB57kPkQF6hZehoyhIT79gfKOU8X/sgZ926K/aBa/MW799L2dUiP4VGPW35fuRywiwSCP
	 hKzp9xTRcgNe1S41t0cHdRtonVSxeMMdBULBkhCxXy5U2xhb3V+u0tGUKyCpDMYyXDt73
	 APheQcIzz8PD7VQA47OECIGUTnQ/QLJEqtdVnKdwOCxqL+/8FTndmmLoWdVEGlMicYncV
	 07U340RoB9/tC+yIzDF8RZTq/7BH66B19myNYsCRUWjIeKmvUWXvRjP/c1v5IYCScWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XIFn/wVo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FBD606A31A;
	Fri, 25 Dec 2026 06:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIFn/wVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1491F000D9;
	Fri, 25 Dec 2026 06:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798181891;
	bh=rQWpRuT3mBbJmDpGt2cUhA6gc3/uD+1D4HTcbiuD1YM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XIFn/wVoF8det+F8k9ipAiuw2E6x18L2+K3BhEGpOajJ9zp4zM24KUrKbGIHgazeD
	 dcgDElCzaiCh1nD4F7xHoUiIUeTOi2M3R31HOJ45pjnMBCK9bU6Cv3LNPR/2KeDT3j
	 1AT2N0HqY7SlSB8zCXy6wX0UA6xk1a5GyhFPKXzH99onofQIXEvtOYRkeyCqsH8xCV
	 Dkm5YQ4jiPxUUFsuMVtxeRZ9lRz0ualbh6GTo3+l1Szw/xlh1tVJDHYxbQ3z5cxPm/
	 d/jRCmvnQeg5nxxO1juwXuLqqGz6VnIrvHSC3Uyjntx5oqGnOYgLpB2IIsbJEY6GXr
	 BEvtiHCUNFcjQ==
Subject:
 Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY type dump
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksandr.loktionov@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 06:58:10 +0000
Message-ID: <179818189086.179043.16583790172317675141@kernel.org>
In-Reply-To: <179800897210.3075337.13439309658448023989@gmail.com>
References: <179800897210.3075337.13439309658448023989@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: advertised modes that include 200G still
  cannot be set on a 200G link.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ice_set_link_ksettings() can release the ICE_CFG_BUSY bit lock while…
- [Medium] This problem wasn't introduced by this patch, but
  ice_aq_get_link_info() updates pi->phy.link_info and…

--

ice: handle 200G PHY types in media type and PHY type dump

This commit adds the 200G phy_type_high values to ice_get_media_type() so
that E830 200G links no longer report ICE_MEDIA_UNKNOWN. It also adds the
200G names to ice_link_mode_str_high[] so that ice_dump_phy_type() does not
read past the end of that array.

> diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
> index 90e01eb49ea21..f49197a3b7ba8 100644
> --- a/drivers/net/ethernet/intel/ice/ice_common.c
> +++ b/drivers/net/ethernet/intel/ice/ice_common.c

[ ... ]

> @@ -605,14 +613,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
>  		switch (hw_link_info->phy_type_high) {
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2:
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4:
>  			if (ice_is_media_cage_present(pi))
>  				return ICE_MEDIA_DA;

[Severity: Medium]
This is a pre-existing issue, but can concurrent link info refreshes leave
pi->phy.media_type wrong here?

ice_aq_get_link_info() in ice_common.c stores the firmware response into the
shared port structure one field at a time without a lock, and
ice_get_media_type() then reads those shared fields back:

	li->phy_type_low = le64_to_cpu(link_data.phy_type_low);
	li->phy_type_high = le64_to_cpu(link_data.phy_type_high);
	*hw_media_type = ice_get_media_type(pi);
	li->link_info = link_data.link_info;

The service task reaches this through ice_link_event() without RTNL, while
ice_set_link_ksettings() and ice_open_internal() reach it from their own
contexts.

If a link changes from a phy_type_low mode to a 200G mode, could the stores
from an older and a newer response interleave like this?

CPU1 (older response)            CPU2 (newer response)
                                 li->phy_type_low = 0
li->phy_type_low = X
li->phy_type_high = 0
                                 li->phy_type_high = Y

Both fields are then non-zero and ice_get_media_type() returns
ICE_MEDIA_UNKNOWN. With the link up, ice_set_link_ksettings() would return
-EOPNOTSUPP until the next refresh corrects the value.

The new ICE_PHY_TYPE_HIGH_200G_AUI4 case also calls
ice_is_media_cage_present(), which sends a sleeping admin queue command
between the phy_type stores and the media_type store. That widens the window
for this PHY type, as already happens for 100G AUI2 and CAUI2.

Would it be better to derive the media type from the local link_data and
publish the result under a lock?

>  			fallthrough;
>  		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
> +		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
>  			return ICE_MEDIA_BACKPLANE;
>  		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
>  		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
> +		case ICE_PHY_TYPE_HIGH_200G_SR4:
> +		case ICE_PHY_TYPE_HIGH_200G_FR4:
> +		case ICE_PHY_TYPE_HIGH_200G_LR4:
> +		case ICE_PHY_TYPE_HIGH_200G_DR4:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
>  			return ICE_MEDIA_FIBER;

[Severity: High]
Is this enough to make advertised modes that include 200G settable? The
commit message says:

    ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
    up, so the speed and advertised modes cannot be changed.

These new cases let an up 200G link pass the media_type check in
ice_set_link_ksettings(), but ice_speed_to_aq_link() in ice_ethtool.c still
has no SPEED_200000 case:

	case SPEED_100000:
		aq_speed = ICE_AQ_LINK_SPEED_100GB;
		break;
	default:
		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
		break;

ice_adv_lnk_speed_maps[] does have a 200000 entry, so
ice_ksettings_find_adv_link_speed() turns it into ICE_AQ_LINK_SPEED_UNKNOWN,
BIT(15), instead of ICE_AQ_LINK_SPEED_200GB, BIT(11). ice_update_phy_type()
then never selects a 200G PHY type.

On an up 200G link, doesn't that give the following results?

- Advertising only 200G modes still fails with -EOPNOTSUPP, because
  phy_type_low and phy_type_high are both 0. link_info.req_speeds has already
  been overwritten with BIT(15) at that point, so ethtool then reports no
  advertised speed modes.

- Advertising 200G plus a lower speed supported by the media, such as 100G,
  returns success. However, it takes the carrier down and calls
  ice_aq_set_phy_cfg() with all of the 200G PHY types removed.

- Advertising only 100G now succeeds, but no later ethtool request can select
  200G again.

In the two successful cases the mask without the 200G bit is also saved:

	pi->phy.curr_user_speed_req = adv_link_speed;

ice_phy_cfg() in ice_main.c later rebuilds the PHY types from that value, so
200G stays excluded across later PHY reconfiguration.

Before this patch the media_type check rejected all of these requests while
the link was up.

Should ice_speed_to_aq_link() also gain this case?

	case SPEED_200000:
		aq_speed = ICE_AQ_LINK_SPEED_200GB;
		break;

> +		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
> +			return ICE_MEDIA_DA;

[Severity: High]
This isn't a bug introduced by this patch, but can ice_set_link_ksettings()
in ice_ethtool.c release ICE_CFG_BUSY while another context holds it? With
the media types added here, up 200G links now get past the media_type check
and can reach the error paths below.

Several failures jump to done before the bit is acquired: a failing
ice_aq_get_phy_caps(), an unsupported advertised mode, and a mismatch in the
base settings. The acquisition timeout does the same when another context is
known to own the bit:

	while (test_and_set_bit(ICE_CFG_BUSY, pf->state)) {
		timeout--;
		if (!timeout) {
			err = -EBUSY;
			goto done;
		}
	...
done:
	kfree(phy_caps);
	clear_bit(ICE_CFG_BUSY, pf->state);

ice_ptp_update_cached_phctime() in ice_ptp.c relies only on this bit while it
walks vsi->rx_rings[], and it does not hold rcu_read_lock().

Could this sequence lead to a use-after-free write or a NULL pointer
dereference of a ring?

PTP kworker
ice_ptp_update_cached_phctime()
    test_and_set_bit(ICE_CFG_BUSY)
    starts walking vsi->rx_rings[]

ethtool, unsupported link mode
ice_set_link_ksettings()
    goto done
    clear_bit(ICE_CFG_BUSY)

ethtool, channel change
ice_set_channels()->ice_vsi_recfg_qs()
    test_and_set_bit(ICE_CFG_BUSY)
    ice_vsi_rebuild()->ice_vsi_decfg()
        ice_vsi_clear_rings()
            kfree_rcu(vsi->rx_rings[i], rcu)

PTP kworker resumes
    WRITE_ONCE(vsi->rx_rings[j]->cached_phctime, systime)

Could the failures where the bit is not owned jump to a label that only frees
phy_caps? Replacing the bit with a real mutex would be preferable in the
longer term.

>  		}
>  	}
>  	return ICE_MEDIA_UNKNOWN;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179800897210.3075337.13439309658448023989%40gmail.com

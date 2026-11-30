Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056886;
	b=PGF+JUafGYHtQ9cQT3FVftu4noQbKipnwKSLNVtSESEQENqNm7BSfKWN/fXsKjgwRv0D
	 /BQRM+0OZJgdPyjEiTIHE/oPNUl9RyNaEFiCfq1S9i8ukHMRv1XJfguE/vZ7Ra7m5hs1H
	 ETg9gG2K4VhuA9A2k57lv+GE1685hUQPuMJslDtOXKyagDix6rg+87VupWMtdXLd/UyiA
	 cMzXLqcP7BLQ90Su+yD9bEqK0xmQf57iir6yJa2xX1qESrxG1ymEhRaK4LhfPtnKK4hhN
	 rhBQC4PZdnhVeQJaGrxNkRt7MucpsTeYEHVEcSXo5AqYTpY3qlFXyZBDr7UhIZ93HFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
	b=ROymxzimB00QxbCYfaA+ta0L6q870nQazCxTnUv67xQm9W5+N6g7YtZYuFD2j92KVwMZ
	 LH+Yr4jNX0DJciiYdqe6RUdJ6BQx0LdK2Yfbqy7hcdSATzQ0ZeQghVfrn9xAQobSvmCes
	 fjQNcR7qS0dud6evRfrepJxv6bV/7Rj9ffxFOgGSeNa12fy6BqcNfidyMVFBc1EELZcUV
	 w8uEQlA1ezxnQXZd0q6HOj/Cd89nmTkBWdQLOJxvgjbCxPN2XTYdRiHcJbTshlnlAD8CU
	 fEIupgo7fED4e2hDAgG1BJso7+UP+ohxtt+T8x7dMzGTJSHHa8WJijxZRaopv3zAjPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6yXbiTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19DA606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6yXbiTA
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6ddea4b8ec9so242016eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796056885; cv=none;
        d=google.com; s=arc-20260327;
        b=j5UndJzESxu2pccFCF+55a6XJS9C3GbIot8Lv3W86QQg9GmpLXMYF9+e4iyPhcMJco
         zSucvqZe7i5N4RV1jx94IHfAwrK/gNv7pjk4UBUla3OnROO8ILGt3gaBL9B+g6vx1Mwx
         vJ+grE91Ms19cdpnx1vQemDCaC5L8OzW+lP7CEbWttk+yU+/aIrbozhaaRzz3WlwH+la
         90DwW0vOkQ5cvCh2e/XkKJNK4cuJ38HThnmhgtOA/47nDnu8WURna1IKbb/YsdtfIeil
         KEDlC58JPNfOIE5qh/K6J4hTXZ2pMeNI71rtin1uJ9Weynd0sR43Bl+4xYur5CvvVlSu
         4WBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
        fh=s29UVXCFKHCFaewLiImkWyN1bmruEKI5k/rupBZcrMM=;
        b=jju2I8+kM8EFly4QDlhcTZ1mNSlXOrqjeu7kRXc1mt1SwQWTCuBU8sxSyeFzZJflG8
         32MCa6ZbIXc7kaih/tvihfq3jHNmf5EKC1y8kuF7pGlGbSfoKrJIxGLvpA+2n1YeuGsU
         0ytXMtKe/1Lo2SKrXJ/ER4765UTanLvckTtE8GNb7CQQlrVYTkSU/kd8dM3/y4hPMxxO
         hLoauPbwkj1HFAEJltG3sSGC2/yrlbT97Wp71Pwl3783FmECo42Fpv5bUuKB921vJ4eo
         9WllJVGk5itKM+eJkSJwQ1wtFfeip6w9r239ztHhj5E/Hb78ZqvWWmB+J+2t4UBL4YtR
         MaJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056885; x=1796661685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
        b=u6yXbiTAvjUNz7qyQaBaJx7dMOz+oXZdnTJX2nHJj/jGJWL8EjPUm7VM5bs0fcoz21
         tC2nuKqqq+lN0jgSo0sTPLmx5U4MTGq3ZQOG25B5px3FJRdWBMkQzvJaEzr16sfuugfH
         RxUQNc2uxV+fj6THtqNsJ16tM1fQA5q5wf1FQ2nd9DbnVyDV0MShFTgr6A67/uL4cOGr
         56OLShanOtPW2p63ecWKxtksPr+a+6vL7pBpHxa2vMDf2XPyMYPqqOuBSzNL8ZCfC7dB
         CmL9wsLJHxWkBvk1aVjlgWiyS0BrFn4zMyeQp/BT0wI4y/1bRwWie2LVi7DuTiHXWQtn
         XcAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056885; x=1796661685;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAYaU4LlNxNJFJvwypCiJcV8Ecps0yNI+S/NO3m2YRE=;
        b=EFHvPWCSTANYn0nUAaYSyP1kyCUGgya9mciDC0c+XFwR10e2irbHAxRqrzbuRtYJSh
         O7oGbJuAUwNeRIxqsGqU1dhmBzaAQZtCRHw3EwT1pG6u2Z1xLXm34kzwlYIystSt4Emo
         6Zjav251D9/AjcskLkrE1iDJ30bj5xFONWIu0W47JNLDbg7QlhyUTSqkmwfbrx4kNXJo
         LPF5fwtO4m0oHwn8EY16+lrn5MnN8uxwrhdZ2kgZSuFh1Ac1547R/DQr8hb+GTyVxmPo
         9gDNt0gu82r0My+c387H7iR+MfCd/xYdpeGti35LRdfKs+sTHQCCjPRc8uHfCCdoaZpM
         LI7g==
X-Forwarded-Encrypted: i=1; AL+hErEKOov5ITpfrmnWk1RvY8qTO+zL9kad93mNcFWHf+Ov/no1KJFw/wSCa+DsWAbEtlVOoczDF19WJ9S7lQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sKD+0IBJCtx4Fm8peBzq5x02duSm1SYBHIvI2dTiYgeguMZNe
	9hTrnU/2QhAKFuZS8sQSbnUdorn3esqUea1X/4duy9kyrSMuDRXyrWtMyN1hi/ZNthDpopsuWCL
	o8TJLW+/Vd9mIFaoNfSR2Ud7I1ImspD8=
X-Gm-Gg: AZFdTZc62x/T/f30CLMYdnxopPNcSIQl3iKcnNhNEtdZTrP4SMSoYcNlBdsv9o1pMjs
	zTF9yLRJ326joSy6ceZ2iVIPcQmshmLx3x7fvOF914SmJIIWI6DAhu89FoGlbzQ6dAWb/LJAtJU
	5gqOoiOc17FdmzfvnKu2OiZtjnbc/ekaKMy37IQatmj0znhJAcsfzcI7X06BT88fP7s0Q9XNQCD
	+ncJhuXCJFt/l13B6y2YK3kT2fp8lLpWsSJEaJzX1UGq5NVdvkHEM8nehiFfJiDYWVjqRYVvVZ4
	dhrZGvY/ySa5qvrPwrC5FpE7sXsn2TaKutCB5uJwmz70Yr/Am7TAGXTmiwnrgDzuObPJi5cfPKf
	z3yfmG1TKRgoDQsg0ddYclxxz2GFBldpIbJvfLhUrZ2bXrlanWpFLP/AJn68YKAnOlzNrrSWGgH
	9mfyJVhTBdupEzxwFymYlj2o9LwWFHvRuP0ZF2zfABnh3Fz+t25Xt8NBCu6Zw=
X-Received: by 2002:a05:6820:a781:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71b393836f1mr29988570eaf.2.1796056884521; Mon, 30 Nov 2026
 08:41:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e6531502-2a60-48bb-b15c-a442b083fa62@gmail.com>
In-Reply-To: <e6531502-2a60-48bb-b15c-a442b083fa62@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:41:12 -0500
X-Gm-Features: Aa3M54p5G28oDqw1NG66NwtK_A8BZ5LR3Tyc0fK4ltN7MmSDEiZwVPozJEUab2k
Message-ID: <CADnq5_NPt_0zPPvDcp4xzTojc7CF2cz263hHbaZg1UMdwC6Gkw@mail.gmail.com>
Subject: Re: [PATCH v5 2/3] drm/amd/display: unlock secondary tile on Apple
 4K/5K iMac panels
To: Richard Lane <richardlanedev@gmail.com>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
	Rodrigo Siqueira <siqueira@igalia.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Acked and applied.  Thanks!

Alex

On Mon, Nov 30, 2026 at 8:44=E2=80=AFAM Richard Lane <richardlanedev@gmail.=
com> wrote:
>
> Apple 21.5" 4K (iMac18,2, iMac19,2) and 27" 5K (iMac15,1, iMac17,1,
> iMac18,3, Polaris-based iMac19,1) Retina iMacs expose their internal
> panel as a 2x1 tiled display over an eDP root link and a secondary DP
> link. At boot, the panel TCON operates in single-pipe mode and holds the
> secondary DP link's HPD line low until unlocked via DPCD registers.
>
> Enable native tiled detection and link training for DCE < 12 Apple 4K/5K
> Retina iMac panels:
> - Latch the root eDP link via DPCD 0x4F1 prior to reading its EDID in
>   dm_helpers_read_local_edid() on Apple hardware (DCE < 12) so the
>   TCON exposes its full DisplayID tile properties even when Apple and
>   OpenCore Legacy Patcher (OCLP) EFI folders are absent.
> - Point the secondary DP dc_link to the root eDP dc_link
>   (apple_imac_peer) during EDID quirk matching on DCE < 12 iMac15,1
>   (AE01/02), iMac17,1 (AE05/06), iMac18,3 (AE11/12), iMac18,2/19,2
>   (AE19/1A), and Polaris-based iMac19,1 (AE25/26). Match both single
>   and tiled IDs while checking connector_signal =3D=3D SIGNAL_TYPE_EDP so
>   only the root link sets the peer. DCE >=3D 12 support for Vega-based
>   iMac19,1/19,2, iMacPro1,1, and iMac20,x is documented as TODO.
> - Latch the secondary tile via DPCD 0x4F1  on the root eDP link when
>   probing the secondary link, allowing the secondary link to read its
>   EDID and populate DRM's DisplayID tile properties (has_tile,
>   tile_group, and tile_is_single_monitor).
> - Write the 3-byte Boot Camp source table (0x04, 0x1d, 0x03) to DPCD
>   0x310 in dpcd_set_source_specific_data() to unlock the secondary tile.
> - Unlatch both tiles (0x4F1) and clear DP_SOURCE_TABLE_REVISION (0x310)
>   and DP_EDP_CONFIGURATION_SET (0x10A) in amdgpu_dm_apple_imac_unlatch()
>   during dm_suspend() so the TCON returns to single-pipe mode for the
>   EFI boot screen across reboots.
>
> Signed-off-by: Richard Lane <richardlanedev@gmail.com>
> ---
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 19 ++++++++++
>  .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 35 +++++++++++++++++++
>  drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
>  .../drm/amd/display/dc/link/link_detection.c  |  5 +++
>  .../dc/link/protocols/link_dp_capability.c    |  4 +++
>  5 files changed, 64 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 3d2201285888..6275a585593c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -1610,6 +1610,23 @@ STATIC_IFN_KUNIT void dm_destroy_cached_state(stru=
ct amdgpu_device *adev)
>  }
>  EXPORT_IF_KUNIT(dm_destroy_cached_state);
>
> +static void amdgpu_dm_apple_imac_unlatch(struct dc *dc)
> +{
> +       const u8 zeros[3] =3D { 0 };
> +
> +       for (int i =3D 0; i < dc->link_count; i++) {
> +               struct dc_link *link =3D dc->links[i];
> +
> +               if (link->apple_imac_peer) {
> +                       core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISI=
ON, zeros, 3);
> +                       core_link_write_dpcd(link, DP_EDP_CONFIGURATION_S=
ET, zeros, 1);
> +                       core_link_write_dpcd(link, 0x4F1, zeros, 1);
> +                       core_link_write_dpcd(link->apple_imac_peer, 0x4F1=
, zeros, 1);
> +                       break;
> +               }
> +       }
> +}
> +
>  static int dm_suspend(struct amdgpu_ip_block *ip_block)
>  {
>         struct amdgpu_device *adev =3D ip_block->adev;
> @@ -1677,6 +1694,8 @@ static int dm_suspend(struct amdgpu_ip_block *ip_bl=
ock)
>
>         amdgpu_dm_hpd_rx_irq_work_suspend(dm);
>
> +       amdgpu_dm_apple_imac_unlatch(dm->dc);
> +
>         dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);
>
>         if (dm->dc->caps.ips_support && adev->in_s0ix)
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> index 6192c0f6086d..0863628c9d67 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -29,6 +29,7 @@
>  #include <linux/string.h>
>  #include <linux/acpi.h>
>  #include <linux/i2c.h>
> +#include <linux/dmi.h>
>
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_probe_helper.h>
> @@ -173,6 +174,31 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_li=
nk *link, struct edid *edid,
>                 drm_dbg_driver(dev, "Force FreeSync min to 60 Hz on panel=
 id %X\n", panel_id);
>                 edid_caps->panel_patch.force_freesync_min_hz =3D 60;
>                 break;
> +       /*
> +        * Workaround for Apple 21.5" 4K and 27" 5K iMac 2x1 tiled panels
> +        * (eDP root + secondary DP). Point secondary->apple_imac_peer to=
 root
> +        * so detection/suspend can latch/unlatch the TCON via DPCD; matc=
h both
> +        * single/tiled IDs and gate on eDP so only root sets the peer.
> +        * IDs (Single/Tiled): iMac15,1 (AE01/02), iMac17,1 (AE05/06),
> +        * iMac18,3 (AE11/12), iMac18,2/19,2 (AE19/1A), iMac19,1 (AE25/26=
);
> +        * TODO (DCE >=3D 12): iMac19,1/19,2 Vega, iMacPro1,1 (AE1D/1E),
> +        * iMac20,x (AE31/32, AE35/36).
> +        */
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE01):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE02):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE05):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE06):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE11):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE12):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE19):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE1A):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE25):
> +       case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE26):
> +               if (link->connector_signal =3D=3D SIGNAL_TYPE_EDP &&
> +                   link->ctx->dce_version < DCE_VERSION_12_0 &&
> +                   (link->link_index ^ 1) < link->dc->link_count)
> +                       link->dc->links[link->link_index ^ 1]->apple_imac=
_peer =3D link;
> +               break;
>         default:
>                 return;
>         }
> @@ -1299,6 +1325,15 @@ enum dc_edid_status dm_helpers_read_local_edid(
>         if (link->dc->hwss.prepare_ddc)
>                 link->dc->hwss.prepare_ddc(link);
>
> +       if (link->connector_signal =3D=3D SIGNAL_TYPE_EDP &&
> +           link->ctx->dce_version < DCE_VERSION_12_0 &&
> +           dmi_match(DMI_SYS_VENDOR, "Apple Inc.")) {
> +               const char *product =3D dmi_get_system_info(DMI_PRODUCT_N=
AME);
> +
> +               if (product && str_has_prefix(product, "iMac"))
> +                       dm_helpers_dp_write_dpcd(ctx, link, 0x4F1, &(cons=
t uint8_t){1}, 1);
> +       }
> +
>         dm_helpers_wait_for_edid_ready(link, ddc);
>
>         /* some dongles read edid incorrectly the first time,
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/di=
splay/dc/dc.h
> index 8471dcfe24fd..bd3857267331 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -2018,6 +2018,7 @@ struct dc_scratch_space {
>         bool skip_implict_edp_power_control;
>         bool forced_psr_active;
>         enum backlight_control_type backlight_control_type;
> +       struct dc_link *apple_imac_peer;
>  };
>
>  struct dc {
> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 5b257f003f13..e89664b97419 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> @@ -1651,6 +1651,11 @@ bool link_detect_connection_type(struct dc_link *l=
ink, enum dc_connection_type *
>                 }
>         }
>
> +       if (*type =3D=3D dc_connection_none && link->apple_imac_peer) {
> +               core_link_write_dpcd(link->apple_imac_peer, 0x4F1, &(cons=
t uint8_t){1}, 1);
> +               *type =3D dc_connection_single;
> +       }
> +
>         return true;
>  }
>
> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capabi=
lity.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> index c487c5b87dfd..74954702c5a9 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> @@ -1496,6 +1496,10 @@ void dpcd_set_source_specific_data(struct dc_link =
*link)
>                                 link->dc->vendor_signature.data.raw,
>                                 sizeof(link->dc->vendor_signature.data.ra=
w));
>         }
> +
> +       if (link->apple_imac_peer)
> +               core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION,
> +                                    (const uint8_t[]){0x04, 0x1d, 0x03},=
 3);
>  }
>
>  void dpcd_write_cable_id_to_dprx(struct dc_link *link)
> --
> 2.55.0

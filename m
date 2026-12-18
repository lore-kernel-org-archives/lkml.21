Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599900;
	b=facUsZCs1avJp2WaoI2fJmBzvVlyVtkBSDFfeRGjIi/FlLmfPErfhsml3UfQ0A3+TbhQ
	 cRB3ZWfLmjK9SQaeVOtLk0Akl7NYF3B/sSWeXpANiQK1ERzPsDH56MoEn+GIyhZnRv1yf
	 obYz1jdD0kpf3lM2x/5i9DlAJc4906Tm8l5BPTZzuPE9aR9lvliR7Q3PzO+9low2Nybrn
	 S4oUMeDxflGWrZ4ByCIu7yUPhwtDQMzDrezYURujFDZlGd4rfIwpIPaKdXH1lflzUwOf8
	 i5I2ro0zds3nLJTrNEVXGTpkcc0fueaCjFsoW1IMLUC0TH0kntk5bM9xeab6Tqq2rfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	b=N8+Do36xjPQyyqVtFoChNAZNsgvvW2V/EjpFvaLIWuPQhu5tcBB19RtQcxhc0tSZyukY
	 wVVFl27B11FekPU6kas50LLzsfHql2ddVHMRRVYapDKAMPryKNq941HxvuUi3YDsHnwUy
	 m6bt7j0d0e1AsEKH1XtO4GA7IVHtnbKsbskZW3Q5pUG8w4v8L1+eGrRIypI7X7sPMVIo1
	 sp9MIBxjtzI5BSWhf95aVkSfN/lVTKDAHte+g4lacA0dNUUgUrLX9fDQ/fsf5vlv4bJCl
	 ipqKzXcGceYEUFmj9DZczlmkJaNIcoO6gN9SBaNgheMKWir48FB/eFbVelSPr+FssyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C334606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C334606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id D9570401FF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797599898;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=YjIZoeYpzzn04g7c0vesBoDxQ/UW09iRvjp8qqnxB+LWyNev4bGmBwqSWZglsatYs
	 5JuAFKAEfyuNO0d9n/1PF2hibxYMh8aHZMIF3tSNIEUWg01CwarDNJrNp/BG+Rp/jV
	 CPcV2qlRjC4rjywkHsfzqqPQw6ROBbYo50U3I0rlocoE+DkH1c63e9pBl69v1ILh/U
	 ZZSaO4ATZF/e8SzVn21xFb5OYO2dZ5C4SmRjovrpWyOVkm2a2pAwN5oDBG0pqSSG4N
	 kDFOgWe0xyD+ZOKspcD9tKB3JBe6eJdxjOZAoxwOJYQ2Y59Z+gUf1ntnO0ROngjKO3
	 HCfpax8tzgSnfEun7EFyyhBc7UFB3cV7bMxB/4oiWV74NRmEGarYSSp///EFbOl2Wo
	 bBy/ZUb2XIDG92/yR9h/xGevc0TYKj/M0rNvr8SnwS3O6Y4SYNN6tGwngHZ5uqeoPo
	 qdGHSvX4i8SlBweGsL19+zp06StQ54T81kXFU4n4pMQYechTF3mz/ZnMH6qKjLp+o2
	 l0nEOJcuAhAugF1UJyJ3LHVmH2LZQjV75O5bviu+Dij/DDBoufPiUp0QTAOjtT4G4o
	 b0jpyd6p73bbcgrDNmRxyKyJ3sXWAUwaxf4JKei2EzBrfA0KcRvtOW6R5s/Nt9mNK5
	 mAq/EX164zr2GEnxEr7CBXkY=
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so3037154eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797599897; cv=none;
        d=google.com; s=arc-20260327;
        b=H0AA1R7sUdR+tDJgOP/MAdH0XhJ0y2yL9svjd6Vq/7V4nA9vpGDMjwg0spySDY1vm3
         FkldkqCT18o8Q4PM66MeGhxm7dSuWvR5/y/0nOBRh3O0bTCUO5bkj0pe5DuFkUm/p3t8
         jUhqEc+XJZHiyiTBWtJ1u2qY6T3TscBQ96e/7KfUXNzO5cOFW80VwORFQLa0Mq7afU5c
         /08LtkXADOPCHMmSagdD3r2Ai/9uuR6Ye6RZKMytv4S6C7hVr/7+yAOTYYCprlMIoITc
         PFecNqITv/wnJn+dVvGeQfCP/0YRmp9UyjnVWPiNO74dP3phxDcMjHngqlbJZTRQD9io
         T92w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        fh=NXll3UmGrOGS/aipdXqEn6Yhyf0/vBRHtKYMLb8rc1o=;
        b=KWVhT37O1p1y/9uxKYJLfsr+b/cN+6rw7SAGZ2wO39OWVMIKqO5rES2SBRzodDeAZL
         wYlKEJYuaDfrCE95djN6higohxTbt9IUd0CNWfdFSIOC9ue8Gip42FkTKrsWuYeFUiBb
         dvRs3WBeTRmX/B2pxhCHEZ/mSYpoRFWS0NO5Ex3hlrI6KJUSgYz9anQ1OuiYHbY8vhtG
         xXA5f5duLPYo60njKgERBjycSOERycsJmZaZo7BvoiHEk+vyQY5ByeE9Cm36iX7yyJAn
         UMlKT1ALn9Mp+vLYgq2JUB/t7+984NFrtdZMMDOrrkHF24zIe9xI5qxKciXmN+mt8T1A
         uULA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599897; x=1798204697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        b=e9jpWPO1058Tvm/0q5q5L5BbLyx4sFhMAni09esVORDXZkGf58ZVSvVkM15zopylZj
         uJLvqjChlgk3uEYhksM7FwtV99+xW+KdmzypFpn8MYVsMDFSwpHHrn8G8dxqECrBB1h5
         C3uq9GPaU0gqeJOoPKUABoM5dbe6d5m/EqSmYII6CxI90bLrQu7rt5XgleiCD375tvfw
         kKRyMTzunHoq3v5WZOnoqVsz/VxP9HIrhH6d0jVzMDkzV06ET+v8mnhaQmGJvQ9ZhWZI
         RoBDUyr5xZIhjebMsIVONJZObUEd2uTOhc0oe02gHk/ndKCIRcCzGGo1a/pipcggAUbb
         ozvg==
X-Forwarded-Encrypted: i=1; AL+hErGVOQ3uCLfITQjoKVlUs/b2ATwaUQYTc566B8DIG8aNe0zecQ14l0jGJy3ll2CbCMjUp1UYbWLcMDGit5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK19XTg5tNWqy9u9Kb+l4UbxyBfpKn6IviJL3rOmtMGw8Ofryg
	QkRMri/bGW3/V978hqvNKU1rhSVkIQk8lhuy98/xy04UZL/q9nrmo9UFn/ZVMIxQl0JwWOQzStd
	c3Ix8DpmUZlKk1p/HyZFfgCfR7E+sZgEyoCPyO1D6oWCCPCfdIySHDCsDY5zpXvAXe3EjSXDeEa
	Nzo0zwn21OGe8XsNtij2sCLr7hn28HEN5iADY8Y47jP9/rRZnLjliGtL9T
X-Gm-Gg: AZFdTZc9jTZ0+7mjR8mMPkJnXwmG801Cr8TGXimqEe+ZChveleXX9DCxFgMBp6dOhd+
	FT3a4nC3CcmMhwkdoKHxE4cMFAfAxRd8xMBJ3nDGoRzskGpD+zkIZsDKM8Woa31YN3tYJu6/Xxk
	L4SZgkiWEIzzdOtsZ24zkD9By+DiDM76i71KFm160sNevuEo5OooPcRzYsHjOICFUg4W+4AZ3kS
	eMEFDn95v3YWdiS4wCzfGOM2+H8GiDa/QEzWrSe5PVo9NpynZjJtz9Rg5FKdMmV3+5qLdxbp6gM
	yaJF76ZAwnlxpm1ddaqZGYYNyUmyYlCtdAaZc5ropwaSH124nP/fl3b1eUw7YIyxD7ZOxOyxoG1
	gcnZX
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id a92af1059eb24-1bc08bcaa1fmr5055359c88.14.1797599897106;
        Fri, 18 Dec 2026 05:18:17 -0800 (PST)
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id
 a92af1059eb24-1bc08bcaa1fmr5055335c88.14.1797599896600; Fri, 18 Dec 2026
 05:18:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143152.1367868-1-poros@redhat.com> <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:18:04 +0800
X-Gm-Features: Aa3M54rF443CxrAYC9Gc_KwT-W7ta0RwHgmjWz9PKQ9FCawH2cqwVjtRr12GOZM
Message-ID: <CAJ6xRxWzvrpP4UzePG76rkKC62=wVEoj=YRQzBjJ-BxQCsd6aw@mail.gmail.com>
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Henry Tieman <henry.w.tieman@intel.com>, 
	Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, 
	Preethi Banala <preethi.banala@intel.com>, Kiran Patil <kiran.patil@intel.com>, 
	Dan Nowlin <dan.nowlin@intel.com>, Stephen Hemminger <stephen@networkplumber.org>, 
	intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>, 
	Ivan Vecera <ivecera@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Petr Oros <poros@redhat.com> wrote:
>
> A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
> ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
> port is gone from both the boost TCAM and the driver table. The
> udp_tunnel_nic core is never told about it and still considers the ports
> programmed, so the Rx tunnel offloads silently stop working after the
> reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
> inner headers are spread over all six Rx queues of the test port by
> RSS, after a CORER they all land in a single queue, the same as without
> the port. Removing the port later trips the WARN_ON() in
> ice_destroy_tunnel() because its table entry is no longer valid:
>
>   WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [i=
ce]
>   ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
>   ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 typ=
e vxlan: -5
>
> Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
> programs the ports again. A PF reset keeps the package and the table, so
> it is left alone, and so is a PF that fell back to Safe Mode because the
> package reload failed.
>
> Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
> udp_tunnel_nic state of the netdev from being freed by a concurrent
> unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
> remove rtnl_lock dependency") need it for the port table as well.
> The netdev is looked up only once RTNL is held, because it can be
> unregistered and released while the rebuild waits for the lock.
>
> i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
> port offloads after reset").
>
> Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v3:
> - take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
>   udp_tunnel_nic state against a concurrent unregistration of the
>   netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
>   rtnl_lock dependency") require it
> - look the netdev up only once RTNL is held, it can be unregistered
>   and released while the rebuild waits for the lock
> - skip the replay when the PF is in Safe Mode
> - commit message updated to match
> - dropped the Tested-by and Reviewed-by tags because the code changed
>
> v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com=
/
> v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com=
/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e793557..536251abb84e05 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>         if (vsi && vsi->netdev)
>                 netif_device_attach(vsi->netdev);
>
> +       if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)=
) {
> +               struct net_device *netdev;
> +
> +               /* The netdev can be unregistered while this waits for RT=
NL,
> +                * so look it up only once the lock is held.
> +                */
> +               rtnl_lock();
> +               netdev =3D vsi->netdev;
> +               if (netdev)
> +                       udp_tunnel_nic_reset_ntf(netdev);
> +               rtnl_unlock();
> +       }
> +

Hi Petr,

your patch and mine overlap =E2=80=94 Przemek suggested we agree on one cal=
l
site for all reset types.
May I ask to carry the replay in my series:
my v4 in that thread reworks the same spot in ice_rebuild(), and
the rework needs it =E2=80=94 the replay has to run right after the package
section, before the PF VSI rebuild.
I will split it into a new patch in v5.

https://lore.kernel.org/all/20261208080908.109246-1-aaron.ma@canonical.com/

Resend as text mode only, sorry.

Thanks,
Aaron

>         ice_update_pf_netdev_link(pf);
>
>         /* tell the firmware we are up */
> --
> 2.56.1
>

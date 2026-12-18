Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614325;
	b=DY3n3cSgQMn2AOoAgMz6+fTGyE5cydOx+K/A6VcX0MhV6EvG0oNYSbDwGIvOKNlQ05bl
	 A+gHJHhW90v3HYNDykh9gY2ocWy5eCQQvrF/34W71OWINS4vZwR4997vbZ21KMzzRzoEV
	 S3lXcOQtRA0IxOXjyDLoUz+obOkngM/rKuFErngmnw1I3sCZqS7+RlI0XXv74ZgoTmbr2
	 lxTHNHrDueko+crAK/MEsvvPnMDpPJ30R5/hUZ8c6XcEDO50QPtf/k8GLNMdZcLRCvnTN
	 P+q8VPBRux8qfq8ypJ9lsVR+gGwJ+0AB4K6QI+0CYvnE6N8P2apIK/ZKrlacmjeK5tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
	b=xJnVfAPmetdndY9vsEc2XO5ilrv7Wff9f6RloaoPljv06G6cUYp1KzdytxnZ8EgdDq3W
	 jzjIAlvJNWI8jFfjIveksFyOFlIExvk74a1NhFSLvxiUDQd+/sKC9+HroyF5Ee53f8PfU
	 cUc1fPcliXoyw8BpkM+vV0uC6fYLqyerXaqLumL2FEFOAyoJXDvneMG8Hl1q+RG5UgJTZ
	 dk/HUZdgO9FzIi0ZmJH4DoEmtNEz/1PqHwVtkMi6ntLGrKVE1mkb4OJNBopgfKwueGAyL
	 XrpNYO8MBjNKn05LMFPUcidE34YKghsM3OYphpAZS+tD8fNYUQPrzQ0u0Ezb625LjBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qg5hMPTu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4828D606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4828D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qg5hMPTu
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db0791748so2005034d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614324; cv=none;
        d=google.com; s=arc-20260327;
        b=LySnKuVKEXu813jNPjJx5J2ZS2Ic/zWMs90Ow+LKDdCDA6PqsKAA+9oj9bTRwkVW47
         nkgWosjuTe/vf39CfpN+rczazMY23AK654AUdxX1Lkma/4301kCabxNMGv5eFiDwCPXD
         3utMvs2yExexz0e9XuobqymF+y63DdjGzeDthwo6J/19aSOklQFeyWPW4QpYsiWJNQH7
         3972z3reHxdezlk8vZ7lwzyXpaW305yksHOS6uyW6WVLJpUkWPh0J8JnI38dE1fgQqhq
         AtJMcTW/+2Om3/3BeFr9ugjFrbc5VvEaz9wFOjUfAZ9qCAAxiKnCbd+EzGEHkwbLAkwa
         Pu7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        fh=j2a4peoU7nXsXQnkkLL3FPuYks/f0OEMlvUScPlx2uw=;
        b=p/JRwPuwudXyFd4/3b4VhiUhg0SyIsRRBHS+JNn6HuQucLcd1hEdUIwV4m+zA41V8V
         ZfAW/vpCCjXiHqpzF3xWD+GhR2uBOTEb1+/9aXYpyEu7UQ1G6IERmHCKLNCI7Hyej0zG
         gH7jnFbTaX8YCnlLMAiq7QVY3GHexfXHAbSUI+6EUZGCLI35DKCUPqtpyJLCE+4HmxGa
         xEnTCQaPG5Tv1c0HZRTncH42Ni7QMxPuFZKCYL2EiYEcZ3azKDYP63Ih9n6nQTSFRm+q
         RFfvErDNauIN3YDxiE3rV5Gr+xHec/GbscN5zT2Ayuhmmn/fn96I8kneDR5plogGafI0
         mIgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614324; x=1798219124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        b=Qg5hMPTuFM8WU7PwjLPSWRAoYgbpyAX4+Ls0IqivUJMA3ntTQWDFA7u16b4Gfa1z5L
         ScVyGnfX0+h39pFLCL69yvQ3Cg5SQnJyVmXHnBfHZ8cdCzYGutFawlkmerkYwlHLlpCC
         Duy7+izZA//AVDeSWVTGAKoLG6SF8J5kOIjxGExlnWZeyKuFs/u+7zOPQ0yhYQNYjlF3
         SpavBPIe8eAvdQMnYxsMnKVzGiMOc//E5OVZIjqO6zBB9b5WfpA1GDSPUf5kRPnlRMP+
         9xDIEoRxv1V53qbG4EYMi0AGi2a1KIjGU3iyCIfw52fOZTByQ3hl0MAXWadmEC7NAPht
         x0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614324; x=1798219124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wjba2wrCg/EkLJbq2mH1jHXFfSRTk1aAqIhdRjdaK54=;
        b=hF74tPcbD+2vFGLDGN4rCY/J1Kum9/tO15Y87ZTXG0Su2149QWYyDs/jWqDH+nrJEz
         pq2yqOt5xoLSzlJ4BDXpcn+fpj3dTOqVI4bHy1eToQ+QEZxpwAp7pK1aKf/IovOT7QyD
         LuUXF2q7peWsSoVlR15uekqSO7mTzBkRb4ElO6eUdN5uvfQuU4dwaSlDm2N/D1nWccoK
         KFBLXOWyKACV4FDdDFgraoGkjEJwROoPT1Xk9pp9b1TF0D1F9Sj8/0dqcTjkDY0xIFRh
         aE9mVT3aA+W8nUHpMaVwOX3eK3ImQTyLYnIAm6FeK+WqK0d+Zlhk3yOm3A31iL4DRnzP
         uMKg==
X-Forwarded-Encrypted: i=1; AL+hErFbXFSGAKgCLpnlY2potqxVKiEtIdl8bTvBtrbSDSfyBsW3ly78P6wR+rElR9mZVo+6KjHzEJSTKgSLLpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvqHQrzvYhgmMSOy0SOFPV5ndR0UpHS1pbCnMjGfPAu7ppATdJ
	+aEQsJVlST5GKakRCEATB0U6h9Q+hw7kr9sIzw/T3E3xRJL3+CwnRSz7hjF7GHbgZK1sah5uqzX
	WFnLo8PZARnDgq6mJ83uhP5lQCY+Tzbo=
X-Gm-Gg: AZFdTZeRsQFylT/mEEsM5L6aTtepIxxjDEisynmbMl0MvVtRvlPK8SxU86AgwVeVv8B
	Gl0IEN5vG8RMT1UZ2LHOxsVRsezvE/Xbzl5edL1/jg8ofDeFm8yYepIpFJYlWBIFnuVESOMAD7t
	tqDB7ePtrF2FCLYDMMdNr+5ZmN9RSXClodlaWTfPIMzrRDC7hnHFXqCcfdh8ncRwRBzN7Uv2J7h
	uGW697J7Ria6FIo7C91EIDYSV1xntDkn4VJIe89AHEmiz/aDS/8q4d+GdVMKbZm9mwWbtQgRiTn
	lBOsUZz7xOpa+rv9DPKV3MozFywq4LB165bQqAScMy96tpJMSTSMSbbKxxxDVswZqBsgNm2T3i6
	LmA206RuIttLDLcctQ82Cgg6vjj/lE9pQe4smAE9RWQv6Br5weYymNbMQFIpm8eUtrYGjRdZO4u
	8dlwv8h4pQ98Mhy6juNIgAowRMacuao2+VuE40zU6k0/0LeXXl0+E0jb/4DrezQviltDAw
X-Received: by 2002:a05:690e:118b:b0:67c:3484:f8e6 with SMTP id
 956f58d0204a3-680bd5c153bmr2608701d50.38.1797614323897; Fri, 18 Dec 2026
 09:18:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
From: Joel Winarske <joel.winarske@gmail.com>
Date: Fri, 18 Dec 2026 09:18:32 -0800
X-Gm-Features: Aa3M54oCmb-hLomRgbotAmVWnxZLyZt24zEYla0-d9iEwOVw9MO56Y2-tXYR2RI
Message-ID: <CABKMkPKrTXy6TkHyEBe_Wz9WGS0CqJA8jgjqhX=d-dXrdVSccA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Oarora,

Thanks for the quick fix.  I tested v2 in a QEMU VM on Fedora's
7.3.9-200.fc44, building vkms out of tree with and without the patch.

- Debug kernel (lockdep), two-CRTC configfs device, 600 flips per
round: without the patch, the recursive locking report on
vkms_out->lock on the first round.  With it, no lockdep report in 8
rounds, with CRC capture running on both CRTCs.
- Non-debug kernel: the unmodified reproducer did not hang this time,
with or without the patch, so I widened the window.  I added mdelay(1)
after the spin_unlock_irq() in atomic_flush() in both modules, and a
random sleep before each flip in the reproducer.  Without the patch, 6
of 6 VMs locked up in the first round.  With it, 6 of 6 finished all
1600 flips.

Tested-by: Joel Winarske joel.winarske@gmail.com

Thanks,
Joel

On Fri, Dec 18, 2026 at 5:26=E2=80=AFAM Oarora Etimis <oaroraetimis@gmail.c=
om> wrote:
>
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
>
> Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders v=
ia configfs")
> Cc: stable@vger.kernel.org # v6.19+
> Reported-by: Joel Winarske <joel.winarske@gmail.com>
> Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLr=
Mk9E5V8jMf5Q@mail.gmail.com/
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
> Joel's configfs two-CRTC reproducer triggers lockdep on
> vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.
>
> Stable backport note: v6.19 uses struct drm_atomic_state * in
> atomic_flush(), so context adaptation is needed there.
> ---
> Changes in v2:
> - Also hold vkms_output->lock across event handling in atomic_flush(),
>   keeping event_lock under it.
> - Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f013=
90694a12@gmail.com
> ---
>  drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index ab8ef23d93c4..42c278760f4b 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *=
crtc,
>         return 0;
>  }
>
> -static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
> +static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>                                    struct drm_atomic_commit *state)
> -       __acquires(&vkms_output->lock)
>  {
>         struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
> -       /* This lock is held across the atomic commit to block vblank tim=
er
> -        * from scheduling vkms_composer_worker until the composer is upd=
ated
> -        */
> +       /* Keep event handling and composer_state update atomic for vblan=
k. */
>         spin_lock_irq(&vkms_output->lock);
> -}
> -
> -static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
> -                                  struct drm_atomic_commit *state)
> -       __releases(&vkms_output->lock)
> -{
> -       struct vkms_output *vkms_output =3D drm_crtc_to_vkms_output(crtc)=
;
>
>         if (crtc->state->event) {
>                 spin_lock(&crtc->dev->event_lock);
> @@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc =
*crtc,
>         }
>
>         vkms_output->composer_state =3D to_vkms_crtc_state(crtc->state);
> -
>         spin_unlock_irq(&vkms_output->lock);
>  }
>
>  static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs =3D {
>         .atomic_check   =3D vkms_crtc_atomic_check,
> -       .atomic_begin   =3D vkms_crtc_atomic_begin,
>         .atomic_flush   =3D vkms_crtc_atomic_flush,
>         .atomic_enable  =3D drm_crtc_vblank_atomic_enable,
>         .atomic_disable =3D drm_crtc_vblank_atomic_disable,
>
> ---
> base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
> change-id: 20261218-vkms-lock-scope-77f74f231121
>
> Best regards,
> --
> Oarora Etimis <oaroraetimis@gmail.com>
>

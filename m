Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518538;
	b=dQSxG+OA7SRFLqS14gdyojgYAPzmwcecle8jouEcSBxgti/3sP5zPJTnqn+j8XxnGRgQ
	 dN4851WyRd3PJTedTd6JaFzKpnq93kDS/JswZcufPKc8hK+uNXw1l3X0GLBn7bQZ83lTF
	 TVKD9JIJsy14wGDzhE2BWbmL27nlc+g5YyOS5Dwo/b3GetepfadqNKw3yexuhC87xKWDH
	 55snlf8dB1mM6LgwxbErWb6JegefZxT4Bd6PRhfqD/y3axGCc46hEv1j8VrisdrYneLcP
	 eTJrh+OnFNJ8ugLVHLjXkYZlpby3KozG8EYN3WuaZv51fwlvX/w7Uhrv04wYf7ZBPbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
	b=QB0IY2sy2zAO7k3+q98S9yT3vWtQKeJhlRZ2pd6IVIFXApPErP+VbRBdA9Sod9FSKZTX
	 TbrrfDv/FA/0d07NBbB4WAVOkvlM7NrCsLhex5Ab1jgrSPQlaTLILGAuJQqZIIfpGeoSR
	 /dA4B2t9UG83JpTYbHoNnAWgB4tkLssMlqInYn0OAN2yZw2cFPYQVDVmsSvrxlIJeREqk
	 cNyGOQvN2JGy+8Gzu+DHGcK5Y81ooBgAqlXA+TOAlfRBjrthrwTmqu9LMpJjHgl5Ck0Es
	 8X575nqT1KnKxO9cBkqafuHcal9qBK+cNyxRt62Ov80HiigI3+9Dpwc1HU1/vLFNyZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ykat/v6U";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF86606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykat/v6U
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6f42722a10cso66930eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518537; cv=none;
        d=google.com; s=arc-20260327;
        b=XfalvgAlbonQmqKpMX6zl2swgfCMDelmlrufDGI9pJ9GIeR13unNATuw6G2JYT/zkG
         1FUIg7gwW6O1mhYntvRGaSUEiKH5B7RHPMcWxBEMoyzq9qhntW2xyPycSTDSfKDwnAbi
         xv9Vh/TWb6ewXHDE+v5fpCLh15gVvywWQOj4LbYoX2V0+DlNyjz+jJxNVgRcj16y09s7
         Qo8dKdaNXg2EOIT8SDLTwLFowJydEvBpsMYGQS/4BtCXvvlW4sLTiFxC+LDeabYvi43z
         BSD6dv2gdOSuvpagAmqf0IfmiCNq+vGi1ZWKI5a6x3obOEUXWvbHtV97Yu0kIZxlI3B9
         hnDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
        fh=9HB9MJqOHId25hl05vSnAnmznm93cEr+Og7N/2PxA8g=;
        b=Py/jMd7+pFyPwnRI9T8dS2QgCZiHnhJse2rwGTng0x3r34K26GbRricmS1mje5BQnD
         FZUZQ1CGquSRz6AOH/jgJ/3TYYkf3mqau/snvxeUQdj12SxVaj0FYhHZYiBq7uz98dMe
         FvMAIeI7bLndiZXEC1D3vDfsIQXdGSVS2LnNpPDhDhhlTOb4tW06Gu/XO3nTRA40PhFI
         T/BJFMlHnr59S0Gm7F0d/jwlHnK0Z7wBKPEwgeqF5/6zcoQbufLCVZI7pwONMPrl5Cog
         9hJ0onueS6a4f9y3xeCIBPB9oJ5Uvvr4wizvuMPlkVmKflmyFRdfxcCwE2nZJZCTdgXY
         2GuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518537; x=1798123337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
        b=ykat/v6UUdmJCsHP8bIppqaDNjq4XJFjEQTFAEewd7XVZ8iW/pLDM2JeQORn7sGWHR
         hIqUDRfN2VxAArLdkxvMgAukjT9eeugjCRAiTelnqn/8qDkKN0YBMI1vs+x7fRalr+7h
         hf26wXdC8jRmbjrZrocW8IV1AjPAbFPOQpjqziR7+UdPdg/6JMHCI4jEgZoA/Rss6C3Y
         dgvCJhBCt4NKDvRn1HDvBP8OXi5VvvbkSSaAeHFlIWekqUpKcGXmLyjfZZRM4YvC8X++
         3EonmmFKODJ+4s6zfg4p4Arm3MGCRa+XmGMTs0RIUHEFs7TM46msbGnAmHixavwYNxpS
         aLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518537; x=1798123337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
        b=Un2OFcmmBMRfc5pTVzP2LPJ1tW09d329zRNAzq0MrpNFG1oNp+/wU1JCUU2kmF/ETx
         JfVUIv/NTn4Y7ErxRbRlMHoTrO3DBku3DUL5BoLNPFxeHTGI7kJlmAnYctQpFVlFua5+
         JCKVjOE5eC5t557LfEee/8mvO9u1M9pKWF/a/rFKCnWNlOqTPXIvZ2MttwkEiwm+wuDO
         pMNKRKIsognrpETOQstF1xOq+r7z1Tdr7953R3THsQbTfsYNNYXP+E1uJOapdEfXtgHg
         cm5Re9GM56dQ+M/ZRY6sze/VxjlNhv1HhRVgjGLB7zOLJEIzO9Kvud1Hm4Tsv1r1drrm
         axog==
X-Forwarded-Encrypted: i=1; AL+hErEEx/Qk5epxCuCQ+Scm2b6qhVeFFlfQk8q3UFkTqR56FEb5wKhojy4zyc99VbmO5og0bdGNi+EV/vv8cWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGASKGrogbPpXmKMUK19VtYNEpL/QG1uaeUaJklti4lfrV9vda7
	OWMMSzdJDZi2ilh8uxqbOdhmdDU9EisqF6/qDgLQ3/R4ZB/F+jJArBKmucnl/AoKddxrWeJ56rI
	JP8bfV0CcdXqbdhrez7TACwNJg10GbKa9zg==
X-Gm-Gg: AZFdTZfEt1tN7sTtZNYFLfxLr13Oom6oLUBbd/LnfgZUZdcOH6dlsbiCSCmYOFd7rsm
	VTjC63t0aGlT3epYVgms2yiD61gBFCPLz7OzMPQRrE0r3+JTFyQbACX/9ETtxx8G5/ENzM2+tL5
	HLXKz6WjkkfUAmBbA3tbN1GbN+5q4uuEWXgKW/wd8fcnIFOxH/wlHwVqGB/6U525sZDxrIUdah2
	lbMxfD16imuBna7jkmAGPbbRNPaf/qO2u5/vHFI3RSpDaAscsCHbBi6pMOk3ELJTTzAbUuOC2C+
	OBQnr5SH5KJVU2IsWAyifT4LpsOhBZPv651qYJT/+4ZO8gZCxfEp3oS17jHG+JOP3/uhjXctnlx
	Ov/U6eGF24XxIdd5XAO69SqejXVVrlfNdAev6sGWKfmfyAaD+Vw9CRxQx36/e0Xp3OcITL52X4M
	X0Nhp9lgw1zkwQvPfZU+jAhaglUNvCbFRMJTRdkwthYIKrdpHAVlphoviVmLoDpqok8x5nVKi5M
	6B4264OyzfFVM850rjtQOdH0uJMCQ==
X-Received: by 2002:a4a:d1e1:0:b0:71a:ed80:f0 with SMTP id 006d021491bc7-725d51016d6mr1663655eaf.2.1797518537058;
 Thu, 17 Dec 2026 06:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216151801.418652-1-ekffu200098@gmail.com>
 <20261216151801.418652-2-ekffu200098@gmail.com> <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
In-Reply-To: <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 09:42:05 -0500
X-Gm-Features: Aa3M54oIUVMwhswe-YP6epfPxfYCXxRo5Lf5wvQH0Ci_mqteKYV4EL3yGRTKLYA
Message-ID: <CADnq5_Muf_obMdFoSKME+jH3f7b23fGTJ2SHm1Qucu-0Wtqnjg@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
	David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, Thanks!

On Wed, Dec 16, 2026 at 11:41=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/16/26 16:17, Sang-Heon Jeon wrote:
> > Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
> > doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for =
kfd
> > process doorbells"), doorbell_ida and max_doorbell_slices in struct
> > amdgpu_mes and struct kfd_dev are unused.
> >
> > So remove them.
> >
> > No functional change.
> >
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com> for both pat=
ches.
>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
> >  drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
> >  drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
> >  4 files changed, 11 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.c
> > index 9ff3c1dd4842..f9379029d9a1 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > @@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >
> >       adev->mes.adev =3D adev;
> >
> > -     ida_init(&adev->mes.doorbell_ida);
> >       spin_lock_init(&adev->mes.queue_id_lock);
> >       mutex_init(&adev->mes.mutex_hidden);
> >       mutex_init(&adev->mes.dbgext_lock);
> > @@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >                                     &adev->mes.hung_queue_db_array_gpu_=
addr,
> >                                     &adev->mes.hung_queue_db_array_cpu_=
addr);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       return r;
> >  }
> > @@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
> >       if (adev->mes.use_rs64mem)
> >               amdgpu_mes_rs64mem_fini(&adev->mes);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       mutex_destroy(&adev->mes.dbgext_lock);
> >       mutex_destroy(&adev->mes.dbgext_drain_lock);
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.h
> > index b29633ede051..d87315f6a153 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > @@ -79,8 +79,6 @@ struct amdgpu_mes {
> >
> >       struct mutex                    mutex_hidden;
> >
> > -     struct ida                      doorbell_ida;
> > -
> >       spinlock_t                      queue_id_lock;
> >
> >       uint32_t                        sched_version;
> > @@ -89,7 +87,6 @@ struct amdgpu_mes {
> >       bool                            enable_legacy_queue_map;
> >
> >       uint32_t                        total_max_queue;
> > -     uint32_t                        max_doorbell_slices;
> >
> >       /* GFX11 usermode queue oversubscription notify timer */
> >       atomic_t                        userq_hw_queue_count;
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/=
amd/amdkfd/kfd_device.c
> > index 2200f5c7c38d..b418c2f3c65c 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > @@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device =
*adev, bool vf)
> >
> >       mutex_init(&kfd->doorbell_mutex);
> >
> > -     ida_init(&kfd->doorbell_ida);
> >       atomic_set(&kfd->kfd_processes_count, 0);
> >
> >       return kfd;
> > @@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
> >               kfd_cleanup_nodes(kfd, kfd->num_nodes);
> >               /* Cleanup common/shared resources */
> >               kfd_doorbell_fini(kfd);
> > -             ida_destroy(&kfd->doorbell_ida);
> >               kfd_gtt_sa_fini(kfd);
> >               amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
> >               mutex_destroy(&kfd->profiler_lock);
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/am=
d/amdkfd/kfd_priv.h
> > index 4950a8b9d162..59a67a35870f 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > @@ -371,9 +371,6 @@ struct kfd_dev {
> >       /* Compute Profile ref. count */
> >       atomic_t compute_profile;
> >
> > -     struct ida doorbell_ida;
> > -     unsigned int max_doorbell_slices;
> > -
> >       int noretry;
> >
> >       struct kfd_node *nodes[MAX_KFD_NODES];
>

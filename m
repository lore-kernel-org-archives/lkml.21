Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078497;
	b=urf3cXuq749xPkBtlZatlo2m/m2rQPPoNxuA8PDfe2ojWQuZfIWyuud3otM89wa8J6gu
	 S9J06AVusjogl3bTUD+3qPYWmYmBtypCWjT1i+iKhjfTEow+I9nZUL8KjlX05c+BRIkVk
	 Ja2Q/iC9KoSl4IOvNaGrq72a8mxUUYVnjlNkiyPP0h+WunGiP1ru1+nQQaqZP886MnpU8
	 nspNvdOiE+x0OQqNUUCF1RZhAYdYfOWWWcm/1hMqYjXcp/3abgkqBrfCyeLNsWw4YuPUw
	 z5wkm6EPEF65eAEWSjPKin8GK2HQraP7tjvW0EAnuacQVaXrxwPz80t+KhqG2w+u35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GTFK4EzjKWYEKjJ6GJOwt5lXS6uWTAKFL8JfdTypTw0=;
	b=EPanOgN8oS6VZ16GMMpCGnH8LAAT3KixAt3zhZjQkcgaUMrj1UB6dnFKPnnhfJVDlXbt
	 y2Wos83Ii8JbuD307CA3cd/BbGIGHnTEurL/XgM3oiZTy0guVtJWaB3nf9+W7KHHcddyL
	 hNIZWBJD1N8j9Ve/Uky9uwPIJkhChPdJKt55slRBldGKKjEnLCcaPsXTw5mM4OpDmZiGl
	 s+Nq3G5PtJmT4cG3GPkg+uMmMyr7uL1EsPLr9lt5TmSYblU0DKQutCQv+oQ1tqfcHPbL+
	 xzU2SqyIG7p9czTOpMHhJY6UTvQwoaC/qDNUJ5EZpYai1pAmYFDy9OssEVHWYENHQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="nNxt/FJ4";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5668606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5668606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nNxt/FJ4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51bf011392so697688366b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796078495; x=1796683295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTFK4EzjKWYEKjJ6GJOwt5lXS6uWTAKFL8JfdTypTw0=;
        b=nNxt/FJ4u4biY+vqR2EOQBtfb9s4RHrt6krvNBcNtEwBI9pn+8FlH2iFniuZKNnTy0
         oB8Ldzi8lkBYoMhyyxKBwwEOph+aJZsF++tESpwl8ZhRbqJ2nwSWcXptpD/OWMCYL/Wb
         tisgTAD9IzGueeVh3huixySIox7TaR/O6ECSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078495; x=1796683295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTFK4EzjKWYEKjJ6GJOwt5lXS6uWTAKFL8JfdTypTw0=;
        b=QaItInfaWz3na7L+VK6OBzrGTmiiHP9gBl59J2IatF0Wq9jSfPZ3+AUcgFck/r6RIy
         8C2kAhNJvz0hJNfmsekiagvdB/bHdfED9VobWZNFtGMb8WX+uRJeYkmrZYKbenlhllN+
         FGT/8sbLPPg4biJxCPE/0VFZ05sYUQuAbYH+GOTFv5LgtF8IxIAYJqVWlNx0bRRinHXi
         hTXoHHFD95iiYHKMcFfoPKmsg+ZO7MV5qec+iS3V3L4PU5r4Ad8HKQjloWfQAKHSZtn8
         xNnUqF/Mr41Fu0DucuSrHHm2O0CI+xjWZfd5RZcrExb0VACdwcc55DZirZIoaqc7oHu8
         JXrQ==
X-Forwarded-Encrypted: i=1; AL+hErFSAb7ZCM9RtFrx8HRhQWmcaPEyicFqbZR9uCnOxY+aAK5kR/1hzZ4ufGkGZYxFLGhRD489lY6AkdT1F50=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K70SAWVuCBWbIYx5d5xbusDgf65qf7zbzTmGc+WWgKiFwTB0Z
	kuz4oMRxiVUMfYMh6Prvmla6iXa806vxPM1tYwElmiCIZLX7ePMwm2RBdrjbIU1TsW8/JKfoAH0
	PNGRZMCNH
X-Gm-Gg: AZFdTZd5AQmVTr8FYO5YGVpoD2vmprSMj6jIZr2OUi7v3uGpnAPp5ZPPmcmyxZYApsB
	ikTnsDYtS7qdtdXnZ/75Eg6xdwYew6hBrVNJc0aeXYE4imGLdnnrU7be/3FnIgaANFg4htGG70Z
	Vabr0B65kzxHSVZlRJyFpxW3BicZAgLHVUlNjr5lX3g/Iv3bgeOn1E2L7arcc7s46Yw29R3x8LZ
	ZiIFLJVjB2peFGr+ogH1UHmLL+/wc7RBQjRd/BFnE+lrZ7gJtPHQEYfdHjUZ/5o85Ilggdk0IQ7
	SVtNCwMYT+80m9YXLwAL+HqdphvQHnxX8L9SWtQUPf9ThgEBy8I6LHKtwvCSjwbCseHzjM9EPJR
	TChJ1QpCKRFwfpux9bmBW4s4BqlBcKvnWheTe39ALQ5O+xTFKj6ItzwbE1D4CqpvnwdWfTcz/ZH
	si1bcflxfhUwDpS6zl3dVt6o+KqQBT5PvH+I/DUhJr4hnQd5YyRwx2hxKe8dT7JwnnRVjxV4VjF
	oyZspnBZ66pyX3cpZB6HkFtGfrU2jr1jlKTRNy+VF3wLhitBQ+JFxsRF7dLVM2vj6jqsmE4SYL9
	/pZqVsCVxq/Yjvvjr3eDb5uTlaQ29W/KuA0GpJDDbszS5DW7+GOfL3vgBGouWhAc75c7
X-Received: by 2002:a17:906:7ad7:b0:c51:3b2f:ff13 with SMTP id a640c23a62f3a-c513b30058dmr1969371666b.6.1796078494966;
        Mon, 30 Nov 2026 14:41:34 -0800 (PST)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com. [209.85.221.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1217491266b.75.2026.11.30.14.41.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:41:33 -0800 (PST)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso8600837f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:41:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzk8K7vqZ0M+csRJ/rn7gTX0NVKmIcVWkWenC0BXTkU5Z4Y9otm0FisyIqhn5Ly0QL56xAcyp+Z/2o7ao=@vger.kernel.org
X-Received: by 2002:a05:6000:2881:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4b80908279fmr36271492f8f.50.1796078491718; Mon, 30 Nov 2026
 14:41:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118150045.2414052-1-haoxiang_li2024@163.com>
 <CAD=FV=WQQyw8_bhVi8Y0JbxXB8XP62ivBPUnfrgWGMcLo7qLtQ@mail.gmail.com> <DMYIF16G9BI6.22TYKMLFPA3IM@bootlin.com>
In-Reply-To: <DMYIF16G9BI6.22TYKMLFPA3IM@bootlin.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:41:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ui6NZ1CU2f-iKJ2UXtEx4h2b_DbQ3fGzyUTaCD=eEVaw@mail.gmail.com>
X-Gm-Features: Aa3M54pUwNe6ACZB3-rExaAc83L19LgeLSHRHBiKdkFb5hFmMVHytbSReaXTCzs
Message-ID: <CAD=FV=Ui6NZ1CU2f-iKJ2UXtEx4h2b_DbQ3fGzyUTaCD=eEVaw@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Haoxiang Li <haoxiang_li2024@163.com>
Cc: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
	Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, sam@ravnborg.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Nov 18, 2026 at 9:24=E2=80=AFAM Luca Ceresoli <luca.ceresoli@bootli=
n.com> wrote:
>
> On Wed Nov 18, 2026 at 5:42 PM CET, Doug Anderson wrote:
> > Hi,
> >
> > On Wed, Nov 18, 2026 at 7:01=E2=80=AFAM Haoxiang Li <haoxiang_li2024@16=
3.com> wrote:
> >>
> >> ti_sn_bridge_parse_dsi_host() acquires a reference to the remote DSI
> >> host node with of_graph_get_remote_node(). If ti_sn_attach_host()
> >> fails, the probe error path removes the bridge but does not release
> >> this reference.
> >>
> >> Call of_node_put() after removing the bridge in the probe error path.
> >>
> >> Fixes: c3b75d4734cb ("drm/bridge: sn65dsi86: Register and attach our D=
SI device at probe")
> >> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> >> ---
> >>  drivers/gpu/drm/bridge/ti-sn65dsi86.c | 1 +
> >>  1 file changed, 1 insertion(+)
> >
> > Reviewed-by: Douglas Anderson <dianders@chromium.org>
>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> > I'll probably let this sit for a bit and then merge it in a week or
> > two. It doesn't seem urgent, so I'd plan to land it in drm-misc-next
> > instead of -fixes. If anyone else feels like landing it sooner, feel
> > free.
>
> Agreed.
>
> Luca

Pushed to drm-misc-next:

[1/1] drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
      commit: 5de4885dae61a0e1708402e1fbf8f9d600ef1f4f

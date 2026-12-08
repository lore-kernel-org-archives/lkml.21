Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698717;
	b=p2XqUkw5f7Eeq7cNgdqjvrJlvtvc1dJkq1cxL2C/5PM6A5hRhX28oI6PbhvgkffnPNtv
	 3D8yKViP7ySNUK82UCs8NGFmujVpLqQI5aRQpib4T89Rz086nLOWRKNLqll8KfYwqkFAo
	 Tk9YNGS2mA+z/JkfusgMPrNpyNW3pdv01cju3PB+Lsmr3ccSPRyULfS51OoC7zp+Sgfuw
	 9J1Dh+kEPNlzktzKc5aTS8Zj97a3uh4V/rk+zBHqb3qJ/obR0y2y9RuZmzhlhGccPab0p
	 erBVq5wP9Y0k9PmvIaU4OPJNTFhMDVXdeCwiIxRFoWR+0BnD/wdX8YxSCW0d/bMxBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
	b=AMOME0o5d7zX1abEylfCH2k96uKVPsJmDLGb8lnxl2O8KB5rC8DMhII3vf1KVL1XvQsM
	 Hv8G1yGvRvhIzojiTT2VOBcPdcV5OwBN+VwN3ecEntS0mmxYaRiwzCPARZd3ib+zRUPH+
	 OHdiGsBMYPRJzFMEVydEVCaUDWaiLXJn3ds0WmL8D+RVY2GtzZXyxUXtZifMVp3++LMMa
	 0rR5Za/tl9ckNdRkyfQDiU5KcQsC6MW72vB14AoookO+kG/FuniOvMBVk5At1XuewX3Dv
	 PC9ZpWq/JFkG9bNa3vFEom3F5Bt6oQrLZKykom6/CjZCELKY0oVokYInWxOyFLH+0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4z2hTQ0;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C512D606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C512D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4z2hTQ0
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2c49c3d9so54529601cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796698716; x=1797303516; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=U4z2hTQ0Znl/pB0umaruyMG19Axxpsq/5rj/UI5rSuIF4pHw3gD06T0Oor66KryKCJ
         Rk8Q1EEQmww9s7InTKyWukC1fCUVnNFA5IwhQVNkRzkURJNh/aaenI+kOuEfIgnnBIeV
         7yOMqOM9d/mqnHIe+WuZVmK+gg2/NJUkWx6TWyvmFO9N0AvJHdksypPESsWb6B3XhGWB
         Rbq2TM2BcZcRniRmad5hPIcxy7uWK25tSqu/TbGdRkWb8mzS0LmpyDEgNJO1vHFhm1Pl
         CZCTLjUzBk+ZIwIrnNbHIr58BdvXq85iOhAtESA5hloD8+4ULFLG/yWU+LoCp7lMlgxQ
         FAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698716; x=1797303516;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=k6pKqjV6+0J7REcGD0LUbMvXoIpuidet1NZn2mKUg5EvD1sq2OrB8sPTmUtJBP9UCI
         FiwFVcf5mPMOLua+ED3r/s8rso9qucc30dI/jS3mPxif7RYriaRXLFwuQo9ryOqPW+aQ
         NHFzi+l+xXgLw+iggmFYnTL0jgJZdAnTuKihiQit7/Q+5yH/cnSr8hhwTKPIN+Nw4rAg
         Hfwp3H+cvMv6DdtyGp2pmowUl4nejGCU87WMGGL3vBYHHOVKAJfpntRtR81UpjecfblE
         OeRiLq6uzIJIBz/lYr/OueKTAXTipNyaheQrYOcXIXuWTcAa2E7kUFpKPUMae/6TgsTN
         Slqw==
X-Forwarded-Encrypted: i=1; AL+hErGdSkHikFbx+/Sw2WApIHuh9NeFcGrtVWd0viP525ZbkyLbESYuIrr681Q1G/WdFGX3rjVlsdK+WTlP2mA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oRtYL6eIsshlCSJdNHqh8DlmOknI+29kh49QossCKTYzH1MZS
	l+9NVsP8e75X8sKUapkFYwXOXJaBPRjcB4riDy77WlZ1S0vyxR4SY96fpBmOECprfb1uew4sqgJ
	S41vJ0YqkUA==
X-Received: from qtpa3.prod.google.com ([2002:ac8:7203:0:b0:55d:bbbf:a2ac])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5991:0:b0:55b:e0b6:f2ac
 with SMTP id d75a77b69052e-55e385a8eccmr214747301cf.9.1796698715476; Mon, 07
 Dec 2026 18:58:35 -0800 (PST)
Date: Mon, 07 Dec 2026 21:58:34 -0500
In-Reply-To: <aw_Th2YmVo7pmZsU@sgarzare-redhat>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
 <aw7-Nh5fEE51GYNy@sgarzare-redhat> <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
 <aw_Th2YmVo7pmZsU@sgarzare-redhat>
Message-ID: <willemb.31fca801ed778@google.com>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
From: Willem de Bruijn <willemb@google.com>
To: Stefano Garzarella <sgarzare@redhat.com>, Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Stefano Garzarella wrote:
> On Wed, Dec 02, 2026 at 12:29:14PM +0900, Hu Xinyao wrote:
> >On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
> >> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> >> >index 1e762a4..9dade6e 100644
> >> >--- a/net/vmw_vsock/virtio_transport_common.c
> >> >+++ b/net/vmw_vsock/virtio_transport_common.c
> >> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> >> > 		(void)virtio_transport_reset(vsk, NULL);
> >> >
> >> > 		virtio_transport_do_close(vsk, false);
> >> >+	} else {
> >> >+		virtio_transport_cancel_close_work(vsk, false);
> >> > 	}
> >> >
> >> >-	vsk->close_work_scheduled = false;
> >>
> >> Why we are removing this?
> >
> >Hi Stefano,
> >
> >With the else branch added, both branches now call
> >virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
> >via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
> >directly).
> 
> Okay, I see now.
> 
> >
> >In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
> >unconditionally true, so whenever vsk->close_work_scheduled is set it
> >already clears vsk->close_work_scheduled = false (along with calling
> >virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
> >already false it remains false. Previously, the trailing assignment only
> >had an effect when SOCK_DONE was already set and do_close() was skipped,
> >clearing the flag without releasing the socket reference or removing the
> >socket.
> >
> >Sorry for not spelling that out in the commit message (since
> >virtio_transport_cancel_close_work() is outside the diff context).
> >Alternatively, we could avoid the else branch and just replace
> >"vsk->close_work_scheduled = false;" with an unconditional
> >"virtio_transport_cancel_close_work(vsk, false);" after the if
> >(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
> >already ran. Happy to send a v2 whichever way you prefer.
> 
> Just mention this in the commit message. Without too many words, 
> including only the necessary information. The commit message is already 
> hard enough to understand...
> 
> This is just how I'd have wrote it (just a suggestion, feel free to 
> write as you prefer):
> 
>    virtio_transport_close() takes a socket reference and schedules
>    vsk->close_work, which runs virtio_transport_close_timeout(). If the
>    peer resets the connection after the work started running but before
>    it takes the socket lock, nobody drops that reference:
>    
>      CPU0 (close_work)                 CPU1 (rx: OP_RST)
>      close_timeout()
>                                        lock_sock()
>        lock_sock() /* waits */         do_close(vsk, true)
> 				        SOCK_DONE = 1
> 				        cancel_delayed_work() == false
> 				        /* ref not dropped */
> 				      release_sock()
>        SOCK_DONE set, skip do_close()
>        close_work_scheduled = false /* ref leaked */
>    
>    Fix it by letting virtio_transport_close_timeout() complete the cleanup
>    when SOCK_DONE is already set. The explicit "close_work_scheduled =
>    false" is no longer needed, since virtio_transport_cancel_close_work()
>    clears it in both branches.
> 

pw-bot: cr

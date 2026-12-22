Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969774;
	b=YXlrc8AQN2ZlLfaaFlWrXloKNEfBFzwmirk2mUah8mkRXvsynE20aZM+wuhzE6hIg/sP
	 BYZr53kVR4u1SMXm3PPDzZODUv0wj8uwcBBq8SWNGtRC85eLpf03rQlrVZVWjrD3Tvvvp
	 RZW5U9WNA8ahXAzixdl3el2g/ABwziaqxu683qQZETGsAV6A3nSYJrP4cJvMtxwsJ1y4k
	 kU7Xufk5LkVIS8y0DwmaLPSmL/AdBEDDblXygBECa035lb5c9zriG2WSHXTikUvR8Uiyq
	 lI7TL1WkG9CnLftKI9xyUCGP/l1gxPxaVb15mrQ+ehTtmMWtZk9yltWcQOtqHrjtJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
	b=lu6/P7QUEaNA3xmlWbfR04IRrlVZtGk/cKi1u87MO+mTg14ITDxgcyS0yUgRbp7VZQoV
	 f9fHxx8vFMFzWp2vXjN8yCMi+CQjw3D1vRDW/Z7yj2gIY0vPrhL163N6PtOvri18dESR9
	 x9gL0Be16qm0kyXspGrU0BuxDkQCjwndfbWiEgvG0H6iE5nTRdgRX1z0nrsC/zs26MrB9
	 mGaD+huMjWgepbnlexbSnpzAHwUcW7og/ZpEUTD8UqY4IymGRsVbQ8CTH+dcssgXwu619
	 DwKJz/nkYMOAEJGRAleJS/TPJGHaUJLElGXfJbi2Rozalup7652awx4fYxvayFzrwrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RM1W5Jh;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D56606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D56606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RM1W5Jh
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso13895931cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969773; x=1798574573; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
        b=0RM1W5JhgQXDpyWQMCb4HDeHVl4AZJnNDzeVxvndsb2FCe0xQw3aNEYznsklh0x7/3
         Udt8V0qeYg6CduOseipLhGqCt9DA8+Wu46kW/46Kmrf4C5sHnnCk42VATzVu+b3EzV+h
         9SkK8lLrrN60XocpKQmTjcVn10nxRu5utvmbgyckCccwWy3ujIOo/t/O1DP5S5OV/0+x
         7cJAyGGQpCllwMTzZt1+hcd5vtAcavIhNieplIiiMwXXh9szr7hin6Jv1T5a7Nv3OIkp
         W+p0sZIcJWevHKOvYrVe+tFZ1CQy2NDiTf+SodVIUIpwU0cUEsPSDRU8/xZjHhX8CHIm
         ozxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969773; x=1798574573;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjxl/qsUGU7+UYnR9Bw2nf4jXcAuP6yW2WudsTuTYGA=;
        b=PeygbHJMqqWJaP1+/ru6TGjZ1WfoxVcoWFYFUcgvpuOreIyvt3mRuZDqffrzqONrOk
         /NdUJWs5JwdnndiLX8XUXKwf/QDjBvqfVK5kT4aI0NjRCPrCP6bgTNY9j0Evj84vkFDE
         K/1M8VVnRxBY9wkvG0qQXm7XQ6ShuIQRwogtI/dAKOdWvzWHFeGH0u7yRulMskk5KKs+
         lpkGp/6ywXS4PlSnjVhKfQvRlbSxf1VSfeSAZpkXCN3Ox+YAL0BZ/QgRoA6UirEFrx4r
         ChC+G3PVakPYNSr5nQIFYk4j1EHommR8Pde7oEWjCF/8Do1fKuznoHrE3jzbD8MjR+yA
         lmNg==
X-Forwarded-Encrypted: i=1; AL+hErGgaXHPjHC8bVwXGr7A8uhyYlT3fn2f5tmRQiy7HDJflhgSpw/LJe+BK3NRRd7gYmO6UApfKH8lxoOk+nM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+TGMS6VRWq1ao5N+TJwMjzVHK0/b5EdMMAHyJ1i/O6Sub+kLC
	n5JrjyKFldeZGJzy6PhKDpNT65V+xrnzsbokBkZYMJ2RoQBlq2FmnIUb
X-Gm-Gg: AZFdTZezKG+4kQBM+FtMa1e0/850kTHyNXjy1+DPrInHEAhmMUeE7xQ+vqhi0l2gh3x
	2gzdY9E9yFNzIeY3C6CjBr593p3VDjUR8GtiG0iRW+pOtjFlGqRV2zH1QH40DwwYv84KyjpK5iB
	C7ZUggqAa4gg1WUzb6rxl9MlAgZJqP7QR8Jwda5koILPkq32J9SY/x5xSzkqNUv7OXArLBxKeJr
	52NSpyna1LU6i75OEfCgt5e/6txJHSWaVOS7PoSSkbrJ/OdwVAUvqkRqXiSCaamQxBpqJ2NDtuY
	Uko8cbUFQAQjUx2d+S81zg9gWE2/ANKAzT+2CHBsWbnwuebNoLPoNO7Cg3SsO2jlicodXyiI/Rm
	/cR5WAphGfU4cx5mXsDHtWKkdnLdnPU6GsQ+1Hk699ffn/uv5b8N6+p0xx2ZTheikZHs+0vUTuQ
	rYvBwyjyC6h5fNw3lkzkii0QHkGdLZXfJSIvbn562XQSTEzdzYk+tHMSU6cJMoR/rNZzD4M9aVH
	4BxW54UMvsL0HZDbV4FrZMl/N4y1/uCrHj932eHzyfuRkaMrY65o8mVULQDRDGiiy8EEii1YwYw
	n+b47auI29nWq66vYG/JwPIHTP815/gwieUe
X-Received: by 2002:ac8:5d4f:0:b0:560:70d0:999b with SMTP id d75a77b69052e-5608f509c70mr64365101cf.67.1797969772718;
        Tue, 22 Dec 2026 12:02:52 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560813f7c3csm56819561cf.28.2026.12.22.12.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:02:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:02:50 -0500
Message-Id: <DNRJ39YAUK7K.1BX0GRYQUEQKU@gmail.com>
Subject: Re: [PATCH iwl-next v2 07/14] idpf: psp: add support for psp rx key
 allocation
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-8-stani@google.com>
In-Reply-To: <20261216102331.1525250-8-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for allocating PSP RX keys on demand:
> - Introduce VIRTCHNL2_OP_PSP_ALLOCATE_KEYS (560),
>   enum virtchnl2_psp_allocate_response_flags,
>   struct virtchnl2_psp_allocate_keys_request/_response and
>   struct virtchnl2_allocate_psp_key_v0/_v1.
> - Implement idpf_send_allocate_psp_key(), which allocates one V0 RX
>   key with a synchronous request, validates the reply (key type,
>   keys_size_bytes and length) and wipes the key from the mailbox
>   buffer. The key, its SPI and the generation of its master key are
>   returned in struct idpf_psp_rx_key.
> - Implement the rx_spi_alloc PSP device op. It gets the adapter from
>   the netdev of the PSP device.
> - Keep a copy of the vport ID in adapter->psp.vport_id: the PSP requests
>   are sent without vport_ctrl_lock, while a soft reset rewrites the
>   vport and a hard reset frees it.
> - Wipe the RX keys of late replies, which libie passes to
>   idpf_recv_event_msg() after the request timed out.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Minor comments. LGTM overall.

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |  3 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 43 ++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  6 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 20 +++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 82 +++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  3 +
>  include/linux/net/intel/virtchnl2.h           | 78 ++++++++++++++++++
>  8 files changed, 237 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index 4491ab610c56..bb6bb1b0e666 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1145,6 +1145,9 @@ static struct idpf_vport *idpf_vport_alloc(struct i=
dpf_adapter *adapter,
>  	/* fill vport slot in the adapter struct */
>  	adapter->vports[idx] =3D vport;
>  	adapter->vport_ids[idx] =3D idpf_get_vport_id(vport);
> +	/* Copy for the PSP requests, which are sent without vport_ctrl_lock */
> +	if (IS_ENABLED(CONFIG_INET_PSP) && !idx)
> +		WRITE_ONCE(adapter->psp.vport_id, adapter->vport_ids[idx]);
> =20
>  	adapter->num_alloc_vports++;
>  	/* prepare adapter->next_vport for next use */
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index 1164698a7060..50ef5c037a38 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
> @@ -100,6 +100,9 @@ void idpf_psp_init(struct idpf_adapter *adapter)
>  		return;
>  	}
> =20
> +	/* The counters cover the time since the core init */
> +	atomic_set(&psp->keys_allocated, 0);
> +
>  	WRITE_ONCE(psp->enabled, true);

I don't have any familiarity with idpf, but this looks like the kind of
thing where a store release would be needed.

>  }
> =20
> @@ -122,9 +125,49 @@ static int idpf_psp_set_config(struct psp_dev *psd, =
struct psp_dev_config *conf,
>  	return 0;
>  }
> =20
> +/**
> + * idpf_psp_rx_spi_alloc - Allocate a PSP RX SPI and key
> + * @psd: PSP device
> + * @version: PSP version
> + * @key: filled with the allocated SPI and key
> + * @extack: netlink extended ack for error reporting
> + *
> + * Allocate one RX key with a synchronous VIRTCHNL2_OP_PSP_ALLOCATE_KEYS
> + * request.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int idpf_psp_rx_spi_alloc(struct psp_dev *psd, u32 version,
> +				 struct psp_key_parsed *key,
> +				 struct netlink_ext_ack *extack)
> +{
> +	struct idpf_adapter *adapter =3D idpf_netdev_to_adapter(psd->main_netde=
v);
> +	struct idpf_psp_rx_key rx_key;
> +	int err;
> +
> +	/* Only version 0 keys are allocated, see idpf_psp_register() */
> +	if (psp_key_size(version) !=3D sizeof(rx_key.key)) {
> +		NL_SET_ERR_MSG_MOD(extack, "Unsupported PSP version");
> +		return -EOPNOTSUPP;

PSP core checks this. I think you can remove this.

> +	}
> +
> +	err =3D idpf_send_allocate_psp_key(adapter, &rx_key);
> +	if (err) {
> +		NL_SET_ERR_MSG_MOD(extack, "Failed to allocate RX SPI and key");
> +		return err;
> +	}
> +
> +	key->spi =3D rx_key.spi;
> +	memcpy(key->key, rx_key.key, sizeof(rx_key.key));
> +	memzero_explicit(&rx_key, sizeof(rx_key));
> +
> +	return 0;
> +}
[...]
> +/**
> + * struct virtchnl2_allocate_psp_key_v1 - Allocated PSP V1 key entry
> + * @spi: Security parameter index
> + * @pad: Reserved/padding
> + * @v1_key: 256-bit key
> + */
> +struct virtchnl2_allocate_psp_key_v1 {
> +	__le32 spi;
> +	u8 pad[4];
> +	u8 v1_key[VIRTCHNL2_PSP_KEY_SIZE_V1];
> +};

nit: IIUC the driver at this point only ever advertizes v0 in its
psp_dev caps, so some of these v1 defines are probably not needed unless
they are for something like aligning message types for FW ABI.

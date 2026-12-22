Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966748;
	b=JeN34k3+M2w9kzJ7tfsQDI+gAokh7hOw2j3lOGj/no2ApHbctWVUyOJ1GPQ7FMNtmplY
	 WsbV++Di8wsaBlgKfNiyDudg55n0uqiQnV960qTvXLoEwFLWN8sk8VkEo0oCCW+WYfHU9
	 nxQia8cpoSev5J1qCVmlTAlB2UoJYkVbzIL4XNzsymLGdBPJl6QiSogj12Sl7/RlU7rR9
	 zHiqAPcE/iZIPKZEPXHTksb2/yqVmYFdjanx61Qp+UuVlNfji86ORCLdfq1supvaooRgz
	 rSkHhyE5FUQZdGrPOPgSUAE6OmD2mA47x3W1Ro8L9gAKSdNC0c2543TuNm9XJpUzmzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
	b=RNcjnbiJmp2Fx9M0tNPuhSXRaurtuBXzWTHOf2jypd6WynvarF30U1wiXvR+QZ040J2d
	 zbfQ3UvjOvnYQ/q+q3rK6xuo24U1GjozgsLCj/tO4i32yIKlXRdBNblp2slHe45mol31v
	 a6f/ql245Ak1YDaCGMBtjGH+tRKou5wsyVFFo4Rikpct/o/xQBCsAZB6G24RTZ+tbboCj
	 5ZCfdrV7xg2vxfRad0lqm+Cc3kPF9HvGLBf/OfTb9FM86rOstG/3AJv+9Iz4nm2/EP2Ju
	 JFcSX1eLOd7ZGePURqnaN3KL1Rds0ovXIuV1x+qOAhonONRXFjrx2QccAR32s6/Z/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAGcbNLa;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDE5606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDE5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAGcbNLa
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9525216ba0bso174451285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966747; x=1798571547; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
        b=WAGcbNLa1k6ylHxVdxzdwnbOqvFB4dk9pDlfmrWdnU42hP3zTYFsYqzYup5C6hnz+q
         9jL/iTmDdupiG3Du/F3Y+OzP8moqSvTEeziUJ9zckIPgx6Mor1HNaYIOIZapOZIWiL/I
         TQDB736iynjCkhPDb9o/ev5nG9IwKtybXqYH4SjElBrVMYgK0UM900ACah8xc2uvxEdM
         nkRv/REsqnTh6iWLM9Z+bbztpSG37gTmie99Mdk6huzod9JCLsZnOTBOlAPZIEwf6QC/
         YKRSzNVD69eUI+DJujHmMeOqL2XXU2V0BNcInWDdRkwlyDyNhn7L4PqqEs0sBONZUnV9
         XwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966747; x=1798571547;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZjtwyUXRr+CfyBhll+2nwFzkUSrVb/FBhDdCvN1sdA=;
        b=cd0109m79x5YxC7jGcPpHmj7RWsSJTyxGpTPoZAddpI+r3v+XymYSQZldkj8wp0fyx
         1EER74ErhTc9B/WBQvjrhCAodDpIgjHiPWlK/xSu7eNt4BfRKMUTD9/fQVdL472aP7la
         j8ivPKn7v9ALrSRvKaykN0ffGpGCiQZrHH9CqA8WsYHVMnyaSkZjZPUsmriYPj1+y7bE
         jO69EiRQaVkPj200+kKlB+I3E1FKMxoXUvTnTvL0ULOAO/GI69yDh9zkeumdtVtln/Bn
         MCkOXuUJaZXTWC47pb1A3uO4ZgHU93ih0tkApsHzK8bbS+7v3Zani9hpeoINlJjCw9pS
         rctQ==
X-Forwarded-Encrypted: i=1; AL+hErEhuLOe6mNbDdKcGBiI03e6s3KDXv9DJdf5nvYTBGVNP3pe1/GNbYJqpXP9Knro9hi3Ffn89VGEY1xATDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVHC/4JhTrZ2kJzz6ObgDYytWun4iLhl0tEu6K9DD82HXrTmMp
	woK9X0hUOM46DAigbrlSUIpqGAKNv/nVM548mR6i0e5NzuTGuYnU1kLU
X-Gm-Gg: AZFdTZeqOrJyXSocBh/yVukXlxeGRSY1wHGy8+n18bn3eG6IA8U3GisdFPtD7k8QySf
	itd4P4qag4DwJDf8yk6cCnmYnkPtUzktQ4dWwG3DTo7NZc33K86FkYzPUOUDwLclDWfO5a5KMUn
	MgGioLJBUplD1f1BYudo4LdcD3cVlmK3CTI6Uu1D+iOS+uaY5Dsn+UGbkm+YgxiCQ7kKcgGArKU
	7gadi7IX9RZuZHD6re+zT9TPvjKsUconh0DHwMcj8y1YFiOUodfyA5cK2yH9PBzA+6KsB6GQmdS
	vc5tGPvRnyCXD8t4/MrE6tWr86EoShzFcVyTFUUixrMNkA0qp/NhX/fMZyInqVWWhKQC+kVj1PG
	7TEzMUrO9GKxQh4I16wISuo8BLWzaCiNNWdjzLLtIBf433f1yr7SmJazerEypnaNow4jwr3gAaF
	DGLfjE6yugBxbRjM2JjjA8ef3x9ILdEUEJYXJ+HY/HeAGXNo5SBEJmZljxkWJeZmFCiHt4UtFNA
	aKeOVgG/ApiHDHwjSDup5fVAP8KVdxLMxbt5Xqd9aVdgtZoYvap3sJWZhDAi+jmR2iqpErBHqDU
	jdsuMS+hEWJPABvxP7vYgy8ICnHM8a6D/ttp
X-Received: by 2002:a05:620a:458b:b0:94a:ac6:8f1b with SMTP id af79cd13be357-9562b842c8fmr575939585a.16.1797966746438;
        Tue, 22 Dec 2026 11:12:26 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm863667385a.19.2026.12.22.11.12.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:12:25 -0800 (PST)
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
Date: Tue, 22 Dec 2026 14:12:24 -0500
Message-Id: <DNRI0NTYO9MT.256ILKFTZZYOH@gmail.com>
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
Subject: Re: [PATCH iwl-next v2 04/14] idpf: psp: add psp offload
 initialization
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-5-stani@google.com>
In-Reply-To: <20261216102331.1525250-5-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP offload initialization:
> - Introduce VIRTCHNL2_CAP_CRYPTO (bit 26 of the other capabilities)
>   and request it in VIRTCHNL2_OP_GET_CAPS if CONFIG_INET_PSP is
>   enabled.
> - Add struct idpf_adapter_psp to struct idpf_adapter.
> - Implement idpf_psp_init(), called from idpf_vc_core_init() on each
>   core init, including after a hard reset. PSP is enabled if
>   VIRTCHNL2_CAP_CRYPTO was granted, see idpf_is_psp_ena(). A failure
>   disables PSP instead of failing the core init.
> - Add the PSP device ops with idpf_psp_set_config(), and
>   idpf_psp_register()/idpf_psp_unregister(). The PSP device is
>   registered in a later patch, once all mandatory PSP device ops and the
>   datapath are implemented. idpf_psp_set_config() only returns 0: the CP
>   has no command to enable or disable the PSP RX processing, the HW
>   decrypts the PSP packets whatever the configuration, so the RX
>   datapath has to drop them while no PSP version is enabled.
> - Build idpf_psp.c only with CONFIG_INET_PSP, with static inline stubs
>   in idpf_psp.h otherwise.
>

nit: the bulleted list commit messages in this series seem atypical for
kernel commits.

> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/Makefile      |   2 +
>  drivers/net/ethernet/intel/idpf/idpf.h        |  15 +++
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 106 ++++++++++++++++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  22 ++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  21 ++++
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   7 ++
>  include/linux/net/intel/virtchnl2.h           |   1 +
>  7 files changed, 174 insertions(+)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h
>
> diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ether=
net/intel/idpf/Makefile
> index 81b27a406747..3162ea913417 100644
> --- a/drivers/net/ethernet/intel/idpf/Makefile
> +++ b/drivers/net/ethernet/intel/idpf/Makefile
> @@ -21,5 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+=3D idpf_singleq_txrx.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_ptp.o
>  idpf-$(CONFIG_PTP_1588_CLOCK)	+=3D idpf_virtchnl_ptp.o
> =20
> +idpf-$(CONFIG_INET_PSP)		+=3D idpf_psp.o
> +
>  idpf-y				+=3D xdp.o
>  idpf-y				+=3D xsk.o
> diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/etherne=
t/intel/idpf/idpf.h
> index 7978ca56d1d5..772b8696230d 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf.h
> @@ -28,6 +28,7 @@ struct idpf_rss_data;
>  #include <linux/net/intel/virtchnl2.h>
> =20
>  #include "idpf_txrx.h"
> +#include "idpf_psp_def.h"
> =20
>  #define GETMAXVAL(num_bits)		GENMASK((num_bits) - 1, 0)
> =20
> @@ -631,6 +632,7 @@ struct idpf_rdma_irq {
>   * @req_vec_chunks: Requested vector chunk data
>   * @mb_vector: Mailbox vector data
>   * @irq_mb_handler: Handler for hard interrupt for mailbox
> + * @psp: PSP offload state, see idpf_psp_init()
>   * @tx_timeout_count: Number of TX timeouts that have occurred
>   * @avail_queues: Device given queue limits
>   * @vports: Array to store vports created by the driver
> @@ -689,6 +691,7 @@ struct idpf_adapter {
>  	struct idpf_q_vector mb_vector;
>  	irqreturn_t (*irq_mb_handler)(int irq, void *data);
> =20
> +	struct idpf_adapter_psp psp;
>  	u32 tx_timeout_count;
>  	struct idpf_avail_queue_info avail_queues;
>  	struct idpf_vport **vports;
> @@ -767,6 +770,18 @@ static inline bool idpf_is_rdma_cap_ena(struct idpf_=
adapter *adapter)
>  	return idpf_is_cap_ena(adapter, IDPF_OTHER_CAPS, VIRTCHNL2_CAP_RDMA);
>  }
> =20
> +/**
> + * idpf_is_psp_ena - Determine if PSP offload is enabled
> + * @adapter: private data struct
> + *
> + * Return: true if PSP offload was negotiated in the last core init, see
> + * idpf_psp_init(), false otherwise
> + */
> +static inline bool idpf_is_psp_ena(const struct idpf_adapter *adapter)
> +{
> +	return IS_ENABLED(CONFIG_INET_PSP) && READ_ONCE(adapter->psp.enabled);

very optional: all callers of this are in files conditionally compiled
based on CONFIG_INET_PSP, so could maybe move to idpf_psp.h and remove
the first condition.

> +}

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974635;
	b=Aiitrk+zHwog2Oh8ZHbxsXJYjFrjn0QAL/peykl9ghmh33AFeXuDIaZ1/WuqGUBH8i41
	 rOmuFGX703eETMuZmAFcEWZ9zuE6CmRrWHRjQbRoGddKxa7D0ytyCDXiZ0cTfwi/gD+R4
	 VLUZ/x4+K8Y3H7zOvA5kSV/RH7tqTtUi7qq/JrwrDAsvtQRPcohD2H+8xw3tZ1rBqJrc6
	 QQn84J9JjAClDkMTafckZkSg0xMyJV7IUQDyCFlVQsZMsqsWh9vcfxZCg44d+wGf3mekC
	 m6eAaWahh9/+s3C4zFwSlmAcF08YEE3uIMg95Mpd4otxCzkhx+j3lR0l7/ad2B36DsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
	b=puDqUncW/EJAf8C+XtYYSAE4zAEi4BeEp1N+LakePkJvB5Cs0TG/yEChySmNBcJVu1wa
	 9E/ewCQ3KQL8JlLgXK/WyNZacXbjkWCNVvQDTPN2pCktLC9DGkKzL8jqfCzFg3zhyZAbo
	 Wo0hCc4/S5H9VJXD12+doYvXJgb084jM4cU/WyKbQa7ndmqdeFq+2nEguK7Wznc5ZDSSL
	 6Zui58dWXY/tgO5I/QKopyMdyusLaCFnYFGhz4OzRXkw+MxYizQwKFVqfnUSKEUhJ8kvh
	 /ajzIrvHxxvl16M5FUKOh+usZ7vznWpXeY83iNrLI5AhO0GLJfjswJqraXwMWTUYQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F392606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F392606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMgwFsG
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56074c14164so12461061cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974634; x=1798579434; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=hEMgwFsG4XpcBzwZWrn5zXxxDKNSItOGuKccyGulgDSctJyHduaXPxfobZaSM9BxJ7
         c4tF7cmVQx/Vsi2W/9cXC7mtl+lxYBwQNmxg6n7htt9prd5vUtiDEDr30XyG48nHt2jO
         GgHuMuV9Wu+9McYj/S9pDJ6WF4qFZ7ZtEXPmdYY/gpjWUNPwYirb148W9RmGy5+ltbS5
         8ARXagMV/v+RtfYzCgJE5saymhk7bNHhIKf/QPkIvur3luzm5VrGN4zgqfxmYYpl4L07
         qEjGVEmCnHBq9LzXDKjHdhIBYTRP6VqRTzgaNCEXoW6Hm+F333Je+mjsmIhi0I/zb/Cj
         5qNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974634; x=1798579434;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R5J330AdDLmgDrvtgr44zjssDngPIA+Xq4Dn6wNDhM=;
        b=DZ3STygbGFiI51gAZFT+z9B4GlwiELvg0Ust2yjFMUEViQixSFHyeOM7XyNJQHLLN1
         KyH6zPlU2XBgEgVDVn/qKLv4AkO7gqqsURueB0UmKfguAmCeRvr7TAzSXXH8cN60PTnl
         XzjP1DMhgOCCQK5JndrYqXv1+m91mOKvPAd+JDccJtN3pmikQs7rqv98QN13OoltbztK
         MxJtIAxP2rHcNAmFV9ggLyE6jlv1QbVkSN47NUud8A8SRPrZSHBlB7oD88cSQZXXzB9O
         Y+zDiUkmIjUo6xU0f/qSOUdeZ4ZBikuBAGyoPwvKuP3kuzaCJfWJOTMu5gIgi2rKcc2w
         vggw==
X-Forwarded-Encrypted: i=1; AL+hErHVkMOCjx1YjSfVsThbiDTkyPIT4kAh6WWFzPyTQ/yIbWpbGiNUAY0z6j9OVx478BK6hK2O+x+6pDhsFiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXhRu472Ybgf+B9NjTSd8OFFy4Ttm4H4anC6uPXyC6FFY4di19
	H1HE47X5NfDD8pt6dneg+EifwuZ5X4nrmlhMTCuacTAAcpj9slqbZgy3
X-Gm-Gg: AZFdTZcbTZHbfZtfPznrKS6ZHWDGOrU2U5fexZSd6xfNL0CAPnCBZN/5dUsYrsySD2j
	kb35rAn93Sz4/bu6SuWIk0ElI4edMKT+5H3x9Mpqc18IaRlHEzt5wYJKRXGB2MEjljNRxMlY/wP
	ktJlfcAby257JYH2EEd4xm5tm7HtNe9K8g88zpxf9CcI9letQnmVj2GskBTflXjZ9ld8hBZPgW9
	+8hGxIjUS3qfEKjAEZsSdXka40vO9W2uizUMpGH1cNiTAEO6VZC/5N2yZG5OTjHfwADZ1mQSAMF
	GdOedn/yQXW1OjMEf4SRlCX11Vzfs3MQJBYlvxy54u2vyrRJqIYEZTMgMpub0OyUCOf3MbKbAgG
	ZpAKikj9nPSJn84RnqKadnmZvCmqz0BZJfops9hwNnnYxUMWF2GGNHkW7j7E5YfTsTK9bP/8B14
	mXfOkDaeSFxT9AGaNd1de6Gn7QVhJOhv1IWxSYh11vASWE+PZGjlYZjCKJ4gaNepVgR1CjrALxI
	zlfZkVjlV55KeH3rt/tqa/TIZzj68aLoq41F5aDOxa/BRHhN+WZKj4yxLsalR1g9zLLxzFm2lFw
	jQjJAzhdQ+DVLJzQt8CH6Wqpej+A8e8oyvKQ
X-Received: by 2002:a05:622a:8d19:b0:560:288f:baca with SMTP id d75a77b69052e-5608f3d4c3cmr47858431cf.8.1797974634491;
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm16296936d6.31.2026.12.22.13.23.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:23:54 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:23:52 -0500
Message-Id: <DNRKTBGM795L.2IUDG625IU1SR@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 13/14] idpf: psp: add support for psp tx key
 insertion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-14-stani@google.com>
In-Reply-To: <20261216102331.1525250-14-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for inserting TX keys into the SADB:
> - Introduce struct virtchnl2_insert_psp_key and
>   struct virtchnl2_psp_insert_keys_request.
> - Add the insert queue, a list of the TX keys to insert with their SPI
>   and key.
> - Implement idpf_send_insert_psp_keys(), called from the PSP work,
>   which inserts up to IDPF_PSP_INSERT_KEYS_MAX (101) queued TX keys
>   with one asynchronous request. A request that couldn't be sent puts
>   its keys back in the queue, they are sent again after a delay.
> - Implement its response callback idpf_psp_insert_keys_cb(): the CP
>   inserts the keys in request order and stops at the first failure,
>   the keys without a valid SA index in the reply are failed. The
>   callback queues the work again for the next request, so the work
>   doesn't wait for the insertion reply. The deletion request stays
>   synchronous: the next pass of the work waits for its reply. The
>   callback stops the insert request timer under insert_lock, so that it
>   can't stop the timer of the next request.
> - The keys are wiped once the request completed, the request buffer is
>   freed with kfree_sensitive() by idpf_send_mb_msg_kfree().
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  12 +-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 194 ++++++++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   4 +
>  include/linux/net/intel/virtchnl2.h           |  35 ++++
>  6 files changed, 261 insertions(+), 1 deletion(-)

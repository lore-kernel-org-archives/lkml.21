Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973422;
	b=k90DuVBZpTcX2Tg7eYZxJvcy/jtqWYX4PJRex88S4r08lYnKi8yp+IQjZcbprAHJUkbH
	 NpMkC/5yllQ3zJhXJPbKr+NfHHgH/2HmKv5Tp5gKMSL3FLGqjqkeEPpEtQ0Uk929V/YMt
	 iFX8DGIMuVKb0LkXdqXVPph9eZjpJjsrCWAb0MJBTvoaM732FV7YATyWDCwuwq5BXp6HB
	 hR8k1y+UIEUUudroTBviQWGI0IX2+X9eBS5tgCcMouph4syWdQFEf6VKs/MZw1GbtBoUw
	 ZdYwu0Yu6k9TBp+39K9EAaxBP8DaABbmaYJMBjdwUo/xzIUd4Dc4OWL4WNiqAUlZoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
	b=HL4szBBkpeIIogaCYBGSpuPu4PR3jbQ6gcKntK2l+dz+WcTjiPCMh84N4EljZ5NF9YKY
	 8u73jTivK50RJa0He7qDsZr2jmSEG9yMHSk6KXkrBNPRu/DfvmrFNkx5UkXZcOBno2SQl
	 H8kt7Af7Xp8CXxnWrie5nfEqeHW2mRtobLOd5tSxEVL0sWynJKHiBvS9nzf0BUD6VdiUP
	 JjG8uCpQtzOZcMDcqqPhk2pbWFBofv/TY1E1EdveWOkbXD6kFD5+JAFPfKXaKRS1zxjzE
	 jITPZbZsZ6JsI8nZXEr67FC6pWWMCLH5wjh5KPDUijAZmyGixp//OHAFDxf1dw5smqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96C9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96C9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH8VI2WP
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e6cf94434so12923611cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973421; x=1798578221; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=iH8VI2WPTJr1N2he5T97Jqsex1pIfJYxIkvs/7lBQEs7/Cul2fAu7FhoBI6MURWeFy
         sUfldEP978Kz+OMf4oEolOrIfxSHbfT8mHQMKmEHyg+32yf/LwRAuZ8bSnRhMAXVxDgA
         Z5lhv8Do+yuwbgY01yiFsH01Tr5dyzUk28KjPcI3XeTWYzvn31Bjqu5hxw9Nx2Elas1Z
         3ch486XsU2t5aKWXmHDTZHIvK6APP48DsZ3GXxajlM5AzJYYaFLMUMVmXBIOV7RpxrxG
         +ieL46pshKljpNGRv3V1QDU7/8/ZnBmOaFjpEhS5c4PpZnAl4pCLk2vVNGIeYlCJ4DSj
         uMOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973421; x=1798578221;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=26rENpPwmftPQqGlmR+hdupGlpxAFzX0jFWK4ZY6Y/c=;
        b=Jf0En2VX+ymTRGoCKDORhVXoZp/ekmJxaeZd6GxDLjnfySEjEh+UxexK6VykBd5Moo
         R2HBGhU3vLFn6kKwjqvH8/1t4htfH4MRmg3samHAZTDgk2cehll/rBOZYlu4LL5gjFHj
         bVpEmnip5mxg0vQb5i5roe2/kBO9EApGP31Myb7VMCSbumNdkO25ll9w1OCZDgvebqkw
         eNVu7di2bcSGSjueaO5LhkQBy8+FpDQIQ/Z67AHT1u0lY4OViXXd6d2hjL6BFa6yPp5a
         Kv+K/fLPgP0iCYR+0tq+eGLrAtF6xTvp4v3gElDnuIlpmLvetOe3pNR9REQmn5DXxqsA
         cM+w==
X-Forwarded-Encrypted: i=1; AL+hErFrk1aGmPHAoIgVQQ97TmU/YhY+q6LdPGtciITEkRder9QLSSA4int/0m2ZaZlIsbl0D0eehgSf4ydmlwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDAKzGIbAsZDUfV8TIj08NJs0FHQm7GeCcI5pJ8eIL9e1yevnE
	H7uEOhwMnuO8Y2sd7Hg4mH4a/z2QWO1E+58UB+LZmfEo9Vw3zM0pCfzM
X-Gm-Gg: AZFdTZcQXCCZbF0hupB3XD0zN5CSE4Qk7Yf6nzBUaKz9y0y5FrsHjUfBfNGq74VkLpQ
	4CFYYZIx18mkYnSsH+eRVZr+gJTCrbJlWqbE2N4pI1wmPRQIoE/EuNC2XExAfYN7XVwGUXyQkrH
	JpGrGZY1HgGwfr02eFKdIQm/SPoA5J0GVKHfvUbg7YCqxcVypYpPUNGF/Scjba1NwDNJag5ZClh
	sHWDGKCyNm0gCloA58SDfjc2YTF2gYbIzZJ2vDM2fYAQTcz440VI3K0P/2+Q8z5MjFiq8/9fUPw
	+5+/5HNpwhd8ftbpMoxBrMxiMjbLvdCzDlRnhhPXRMpXuJWIdb4071C+xF1tvvtoYZRvB6Ulx7U
	aIEYuCWV9HtRTCIvbPr1SCyNRtm/TN50gaL6dqZlLFviWaPo/a5sQgJ09eQI9jfI4EHHpBCv4cw
	Zl3/FcsLCAtdjl7ZYp7fI4NoDBBDYLVwxP7i/n52WYV1tQx95JDzeYhzfD8+SSpvVcxa0XOHlo3
	qvZrnA27ENvMj1uhkKG2C3iW0sTwBaGPsZHuUAuDDhmA6FG8fHi66cnwRDzwCZ019ikKtt526rZ
	yHtoz3SAXtb1oCXNpGgXMPOWoOgarFJg9+4qsg==
X-Received: by 2002:a05:622a:506:b0:535:2283:20a3 with SMTP id d75a77b69052e-5608f4c3932mr66143871cf.33.1797973420693;
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm100060011cf.2.2026.12.22.13.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:03:40 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:03:38 -0500
Message-Id: <DNRKDTO717TB.2VPZERWSJWF7M@gmail.com>
Subject: Re: [PATCH iwl-next v2 09/14] idpf: psp: add support for psp
 statistics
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
 <20261216102331.1525250-10-stani@google.com>
In-Reply-To: <20261216102331.1525250-10-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for the PSP device statistics:
> - Introduce VIRTCHNL2_OP_GET_PSP_STATS (566),
>   enum virtchnl2_psp_stats_type,
>   struct virtchnl2_psp_stats_request,
>   struct virtchnl2_psp_global_stats_response,
>   struct virtchnl2_psp_common_stats and
>   struct virtchnl2_psp_addon_stats.
> - Implement idpf_send_get_psp_stats(): only the requested stat groups
>   present in the reply are reported as supported.
> - Implement the get_stats PSP device op. The last statistics read are
>   kept in adapter->psp.stats and reported when they can't be read,
>   e.g. during a reset. They are cleared when PSP is negotiated again:
>   the next PSP device doesn't report the ones of the previous one. The
>   two stat groups are supported independently of each other. The CP
>   only reports device-wide counters: they cover the PSP packets of the
>   whole device, not only the ones of this function.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 58 ++++++++++++++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    | 14 ++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 52 +++++++++++++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
>  include/linux/net/intel/virtchnl2.h           | 75 +++++++++++++++++++
>  5 files changed, 201 insertions(+)

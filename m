Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797889554;
	b=CVzlDWiiB5kyeXr0HAydGJUuxQSjIES5Z0XxsKnLVqucARM9B5DC9nhMqwcwlxTKCwUP
	 oSE44C974R9cP3oUiJXUjNT3RGSO3FlrOHhUXi+3b7PPXrLj1fhBbKYl6xaqNw5KUL7dk
	 /H4WpGBFnV5okZzpso6xpkKpTXSKHbsaRJhNOR43sYQ5bUG5zzKLXmIMeVVqn6AMZluwd
	 5KKkvGLPDteiwNprDHQNmVh70bkf+69rp+29Ka6kkNiuelB7AQ/ZMLSdAXbcl3z5q7x1U
	 muqS8Kgb6A3sqI+JAnsHOPVyxbkqZ4KHfpQAJqPQS56xkjNEqweIDYjFjBS46L7q/gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
	b=RkO7M9Xq4PzJdS38CzbVIu9mVDBpRKRZrPI8nf6YrG3WZ7ORaikEBMsXpdNN99F0ee/1
	 Vv3VyFH/bALwL5td4hSs59Zg1fXghxtN7xB7eGw28uqdCkGAkysj+ILPNC+qALD4DFYky
	 v2mWQU/SJJgTKiViZDndrl5prWYSdF6B+cOJqZWhpDoXoGe5eyrxZlg8Z+3rZ7tsR7Vqs
	 +Zx4kvfBJOyDdLhBcqdLjRW3Njlh7CstnuOmWoJ2CJefgK2PTlLS5+S7gSpCcY685bgQn
	 bFSy60wuYN2kVJQQ8rp89VCozJj8T8foiU296BntTBHLugT074el8iNsVQDml7Ze5Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8B0R0YC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAC5606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAC5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8B0R0YC
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c57aa60091so62279e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797889552; cv=none;
        d=google.com; s=arc-20260327;
        b=r/U7vI6wofdvjqximVC0PG0/e0JCmAXtdjW3VQlujZ8hIcoLL706N4I908UGHjmkoz
         tEfd2hxJxjpTK//R/UmZbla0zNfq75Rt/Rf4bAngJx537B+eMkzgHYhzs+vL6TSrbi+D
         LsCIwWzchuvWd8N24RhPSqd6hvVM1nzyYnnDvE+ghxdAr6GnvyB+pZ2iApwL1XIN5z6P
         Dnr5D4DJqrLPretg7RIVFiWzaFXVYmPhbmAb+Tzo+21nbH8o5tEDSTe1C4GPpYid7lW/
         SnU5y/qkZCggulnhNCzIi67EGsWJ02/COkeJwfgvbN+Iw5Y6aO5NWzzS6ayvEPmJzKL0
         ncHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        fh=0Y/H93HWqA4GuWFmHElrVizVkYLXTV4jolmxvZ08I+g=;
        b=KjBABAESJ5cZJi50rL3A8K/eBlnUUIL2G6E6i48EuKQnOYfupL41LSidOsSezIGfoJ
         /lcq+04NiM3zl5KEkQZjkc0KJb63JuRrDQ1z64CArHbC6t/EjxZRbvh6qbWU3fx9wqUN
         0HeSKangTShevR0vkf9Xu40QDXd8tmTkDhmGcHqokLLbQfNJjN+5i/e5v9ror/7AJl4l
         UyfBRJPLMBDgmg24hhCqPK4Iou8uaRklrHpAdZ8Fm/BQCpHOQzib3AKDuZ4fuqmV5/Pp
         3kuPGJv+WoSeQLzgAbyJ9a0BIzsT8s3lCI+8wKKa8mTJLJBs/Px7u3CLnrt+D8i5f/j3
         K77A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889552; x=1798494352; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=A8B0R0YCop3g5XDuJ4oGIbxWr+kRUTiFcpJb8Hr+ZJm8pJ6xSEHW21lcsfMGhhLA6P
         8yjD6gWCVYE74NhYVqJKQX+2JWCDfoE0n69ddK6Y7x3jILRjs5dy/rpJF9+3QKyzEi2u
         x+XapNbqRvxW0IcXsQZUzko8gie1X7j/RZNnlBDTRFqv4wsZGmGbYB73Bo51qvnuFABV
         0yW2kvnKfkhqJeGi38pWCbbsZKAv1yfQfQCutwtNZR3xnaAnzII8ZwWnxOBqfpxpJ+Li
         NpWiRru7F1ko9xZR7iWyk1dsjtjIw2pqEuJaVGPCX4zunC7MmbC1dWBji/Xw3bkO9jry
         2Q5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889552; x=1798494352;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=il4MK7QxgFES7BvnpUaJn4lXBOFEqRbhcR7Apwvcc8BXkyZY2o/0UGrv5J9sF1Cik8
         AJlanpvxkYI6BetCWLKuYelWArYuM6f05ROmzfQoi/HqzNsljG0WGCWM8m8RPwfCI3qS
         oS14Pp4NawkVnLoRI4OLNWqp6m1XZkSJwlF9+rmiFMeEX3JQG24kdZBpvr3Gs1yn1iGV
         uYD5kKrlbYx2zseD8qEy8obsv+FeDupC6z4Sk1nUNjeJeuSqQ7Tq9oo2RRfVCQWvTHXv
         f0l7VfVHYwgs4Zm9TeN1WAhfhLJojCvTuuOiJ/RryJsaSlUBUC99Dxi2YjbpHCqoDMx0
         HTBA==
X-Forwarded-Encrypted: i=1; AL+hErGY+N6TZC6TxJOaSsZclpjgcFm5fLzwoGJbrBtzoMyorzm68OOQf2K2YEW4ZMVd2iSyVheyI0v37jffrzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4hFkNIcA7AvT0TohFG6FviCMGrq0BvsoItsFc2Pu6HlK0LcbS
	nAoWNR3ONGf/XKfOfst3Ga1TpVs3wPfPAEdS/H38v4To0/AUbp+49QILgyRZ/y8l0Zg2wjw+x2U
	scKX5BpKg0nPp6v6cVwuxdc1HlHb/12s=
X-Gm-Gg: AZFdTZeJ7YMGK95x0sXKdjS7cZkBxHskTo4IXrrbm/gg3Xx8uHoyYftNKxKoykEwUFC
	J6OH1Nryz6gjoow3ELq48Y/lLD5kSyeNO+CIqm01ZhN2AdarIkoe+XGM/hW9zcXq+PZoIMhXyYt
	h+a0tKVRbIVSnwXzwDkXlKwyln25fVwe0xriXcmohBqnjh8Hd4B57czHo5o5nGwUt4b3yiUb8NF
	s0a7uyQD2p5kK0Pq0+aFMZFJgwl8ZyHZmWZvOBRwpPRzDL6JzR+LnucodcHdSjjBBOP+vk9YlO0
	CVcEHzWNK/R3E5O9zGLLetDiobfSIzqxzyoT+NewhixEwShSIlKj+wQlJ6yjsqn6JPVKWL6+x63
	Em3norb45ReD4FxZFSMSQz/YM2q08183jLPvf9BBW7OmP/h6WsBhwNpupC4COFlQSSgeKZejPEw
	4Ih36RWOIAu4aJ7yrvgIX0Kc9bGARnNtMHUh4=
X-Received: by 2002:a05:6512:33ca:b0:5c1:5d1b:9142 with SMTP id
 2adb3069b0e04-5c580a0e824mr2067016e87.13.1797889551865; Mon, 21 Dec 2026
 13:45:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
 <20261221110418-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261221110418-mutt-send-email-mst@kernel.org>
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 16:45:40 -0500
X-Gm-Features: Aa3M54pktDbWrFNxy5pF_jbxt_CwG6imtlEPE1loREsbWIe-9TLQej7QcnzHvdg
Message-ID: <CANY+HFdmfo5to74t3LHSbAaoDJXDp9Jr=WzLJUiiVKVSscajxA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this series. I went back over the test. The data return
depended on a modified device reporting bytes it had not written and
on forced page reuse. I have not reproduced it with an unmodified
device.

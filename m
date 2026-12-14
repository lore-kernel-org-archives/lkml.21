Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214190;
	b=u+nQRx9wbMUBKk7FjrybTk+uUT9hVXYogmKyRgeF36jFoX5h55UP+6T0ymmqezXCmo0E
	 qs23yaUm9LHgnKazwXhRnShWHXryaLCbL5l6iXk27xkeoD0TlUculZbnfGrRqcQq6Rnf8
	 gPqFTYcYZiqs9JpJd++KeYsMUQs2aj3udDY8NXyzUM+UsYBYAWSxcW5XQTAThbTtpyfSD
	 W7cs1G7FubNNKqFMw7KYZh3Ia5zo2L/F7b/d9R38q50PQNPoBwq+xge66d6geri3SWKnV
	 WIcOcpIupEmwYUCqWqaismdfQ8xXgayD3FKqobrX3wzw7kKxjJK+B3HxA4Alg7aLehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
	b=RJ/68xIZfXhUbQLW9ZbbXKuNBZONG7nA+T/u25dlhLaevSqb0wX6NMJG2ohveRfFfteN
	 iYYpxZ3xkxR5+GHdYra6+LMrub0I+4nSNLKLLnQzmb115Z/Hd3RS3HmKmGAfkHp3befwo
	 +eV+C5EoSOQugo2SWPSqd4BScyvFq7axwqPne6t4CIgVi2wOuzk6RQqOS/f0UBUnZZW17
	 uFM5QTktI6cVi9kkleWymljkON14WLS1HCTTK9SOyf9ZDve47agtSJeXCCwN0b2UNFebp
	 kXuGN0bAkNCiWG/s7uQCLrUMi75V1DUUHy2zAaxJdY1yjRI+q6jFC8CvWpGnDm662XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFVlGC9F;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE873606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE873606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFVlGC9F
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4af173320f9so1674621b6e.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214189; x=1797818989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
        b=mFVlGC9FDGz3gdcq+riYJVovQ+gBOqaZwtwFt9s27vUJm2tlYin1a7i5J9hxdij8ae
         9CRPgmkxWyu1bPRxmVcGMoI2ZcPvx4XXwih1qlUbgKA7FMNSfpV5r5FWANkeR+eXwOoJ
         N1F8/AlYSWEpiabvXW6aI1RcykCtYztC8HA1ci4TdVNjzf2uhTz9m3TTRymi+QY1cnJ1
         XtTG8ouQnckXYlkybu2GvllCMhkpJy/08E7D9yRYdVEU0kNlBhC5KAgXrb0nFoxYI/+i
         42lE1vuhksfQVsIFQ5k1qN2eysN+8IXBvaL6TdWn8Rkftw4HV85JgksrdnFnPPsnZQZi
         WF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214189; x=1797818989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD9nX+rHZmofDZ/4VXloDreqGl71HAHXPT2wk1PlK48=;
        b=vO9PLgh1RBkOM9NQ2I7FQXTWQi/vfivl9c528jz4j928BbrDxBTaU6qkEwndXm/oUz
         vpJfMjM97OYJw3SsQnZKVMJyvCgQ44ZXLhSRlHvF5evbRYAzyUxD4QOH9wZ9fmoI7s/V
         DuQYmnmiubI40RzV8Gqo4LS/qDMRuUJ5ILCLBQwjs5Wgtqu/Iqhzp6STSHISVqiH1ECg
         Y6sEJFJCU713SqWAjTsj+YaTRlWiPX8t7qTObdJTKk4wCa+Lep+ssAAG726o5S8Z3SWn
         XpgcDPf6qXBjMuSj5Z+UexkAhFS6EEG8uOF/57EyB9iF76QnYs636kvP4gPZvucyd8+s
         HXDw==
X-Gm-Message-State: APuU4Z9ktPq+/uKmJ13/v0X/E/Uuu7BQ6Cd6P51DDzEPQS87MXAvQQqG
	qGsrKDW6M/TMbDMzhD7vnKtmQVI67tgmFxeLdg80I4liisFVeTs7AsgxVFO6nB+C
X-Gm-Gg: AZFdTZfAJoykw/Eqqz5RweprTCkOOBWYgzVTLI+GDCYKM7kRsRPNYak9X63PyBPtm3s
	GgTJs9919IwYweDHg1FHGCsM9ZW2K0gILSsvShfM/YQqNi4tZ6wjdEYTPWksBH0XqTW4babmuk8
	Tu0Hb4fQ17seM6AwNptDCbwtKI36v2CIoP2dkGByVtR8Ob9Kbe6SHQqZ7bpQiN/MN12usaGCXTg
	dT/GL2q6y9j3vJwqPM7PdrDk6JwzVV58OPQc75s4znE3n4H8ojw/V5AVS30aDtzHCL1lwWEahaL
	MiyF7GjOJmTV0tydCRQ2A2BhFxx9Dbyik/1F8pR88QGVst5/xOiAxleNwJvOtvTSGvBv/urq/So
	IGVi6Gdb78ISTbeR5g55qb/SmF2fVE/GFzvPqk1/HVUKh+k1xCTCf4tVKCW8bbegKr0RC51MsB/
	qhFfP71AKZVIFNc1Wn8h5sMc+v+4vEtfXftfFq0HOW3z7muB0hJMZDH1TBUWa8U9eHprYZ8fRCy
	ON+t+Kx/S10bxfKhmdO7MuIt/oaa2MK9CWYACuR7L5IOhOOcozOgj6ZkL1KMUQpoo27swj8bxMy
	MVMu1T//FAnKmZ00e3u6lugY2a2fPNitjg5OL5GFGsq9ABvOEtbTYzBlIfixnF7X8DqckQETkLC
	1PUqSTFxeJ1vLnEBNjILzbOc5Pha1bw==
X-Received: by 2002:a05:6808:508d:b0:53f:4cb6:cda8 with SMTP id 5614622812f47-57fedbb07dcmr6583774b6e.23.1797214188901;
        Sun, 13 Dec 2026 18:09:48 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f772sm4689117b6e.7.2026.12.13.18.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:48 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] mailbox: Serialize mbox_free_channel() to prevent double shutdown
Date: Sun, 13 Dec 2026 21:09:45 -0500
Message-ID: <20261214020945.2367183-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261026-b4-mbox_free_channel_lock_upstream-v1-1-62d4133162f7@oss.qualcomm.com>
References: <20261026-b4-mbox_free_channel_lock_upstream-v1-1-62d4133162f7@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/1] mailbox: Serialize mbox_free_channel() to prevent double shutdown
      commit: b013ea1dbd07

Best regards,
Jassi

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787081;
	b=l4sS0F0lWFg2V0sYh/96SzfvQs3Ctm/sH4N6WH0CKxdHWpySEj9b1ju7elQmcCoUX8UJ
	 lA6Jdhu1kLp8/5YN0uXn3waW3yZOgMFyTFfk+j4WhjXKE2lnU3zKQ0AJf2gs99ZuExCeS
	 HqZE21NqHbzW65rGzpbf2khA5+OfhSj0ZjaoHBZ7srZMkHWFPUsKdzjyIizW1KtfcRiar
	 uixAAboU02v/7ntOQFRlFg0u25AGp0yZLzOzZcEWW/evkXj/nRV4nMlxlV5qj1WlZQQWU
	 NZcG0IQJ+ELjLUhE8nTiSYeNqfURa/DsU6J2Lav1AMQma+TU0cr4Nc2dED+q8ZTRh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
	b=wHs9feaCYL3tf2Os6lx8Sze1VVRWXfH9T/pVCI5ZQUqREiCBYSd6i9QPCmaPx32Pzq4q
	 mXXUPfsduigj21DkEUiP5RJ0uO6AIzwFGjUhzUNjAmWxr0tXhf777U91nq1UOyegy9XJ2
	 x65sIeWfLqXtycynJjEM8J+UBoTRMrdOKUo7C8Lzr+sT1iqzF+v7muKF6wETFhwFR+hS4
	 eVj7YXR6S+yP77rWtFoypQtEbfBQ5J/ouX7Ul2VTS3DaJp3/BNBHpK41XdNJJmElvY0bR
	 d8R42FXckvoiy2XVzZaoJ/GohP5XOo8YXWH8q++vGviRyzOXl3Cy/Y7Pv0/00FsIVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pEG/engg";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581AB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEG/engg
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so835909c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787080; x=1797391880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
        b=pEG/engg/vCzKj7lwpYSL/Isa41HrhnSH0gfmzCbbkpahEeVeXivhmrWHsdyYlqwPG
         VbRppQCrMR9XGCzV7f7tB13FsinX0nG9f4xXXqzxXv5SHf8L8z6YRAxQhvbGaYXomU3U
         kKG5hCKyuhUF+Y0RAmR8oGTnqtUv+i+y9Grs6/SQgJozUiHSlGjjFx6OGZc/UTfGsfFo
         58NIClUoBKLCjJwKjCMTxZJvUNSELR9cAy52deOJSdkLogk8qVaEjTvoE8N3F3zXDe88
         X8z/VWCX8Qg2OdKUn0LIJUQgvhcg3hckQyXtG5j88Eg+6Lak+SSnT25swwmKekr6gVyW
         Jcxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787080; x=1797391880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1IUyH0ZHIVlZxziyriw5EUaydJCIF+quXhu87AtMsA=;
        b=dHGbJYbFZF5lr/Pfz1MQ7nQHI61LJd1RnmOgD/ELSgCpeapRyxljnbaRD++NQeM9j7
         Vg3jOVibC7NwyyuXr+2UEVt6D6/8E8f/16Fm9f4lrnHKGx6laS8Arz2RQOy7KfHml0xG
         m+oERackRDHyysgBdXdscgOl4Lty+x6vDMhYwJT6N01U0aR2u3+B3fvaHs/Gea9434nl
         iilx8h7F9Ae0ODg6u8CXpDf7GbT+p5U39nwhqwNa7u1uxXsZiQwSh2Csr/bsDnwqPP7i
         l/5/1yn7rld6Rotf5pzY0mraKT4Jaoo7CMfFv1xxeG78zt1H9oTtlmW1tX6sH7mkWTt6
         SYFQ==
X-Forwarded-Encrypted: i=1; AL+hErFb/nVrvzqB5Y2MGnRJ85OZDdpMzFSC5OWcdjOwTmHhVk7bq4aj2GAmU/MvRuzwiWDB0dX1RcmlfBT1AUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YLsEMy5yIyFgLN5G8Sq5AnxSK81B/F22X34OufbBu8/Rlkzd7
	hLbU6svxm7h8YAHDl+YjGjTwvolEDY76aspuTN8I4VXbrGfwh7KdrUbtgrv/QNxV2l4=
X-Gm-Gg: AZFdTZdBJ+hwFZaQVbZWA6Py3WO2yB8wZCinqrQsh6JRFD1m+/j53TJals2WpSuZLaJ
	GlkkHvFO42L3dc/R/vV0uhOdAWf1sCuRiQq5kgWamWmFXfG37SXfRTSq21CWO2NbaB09PputJKi
	bO1W6YUuaJOVh+uRFUWYLWYjluiVUNol0A4b/eiJ2Cs8F+KDC12oaHJ3+g8u1zEQ9hHXIEoQy2b
	tcSH00iyqzr798Qp913kpW3RnHVJieiqcrOay7YpF688EBHWCGQOG+OK9il9w6x8FaZuqeRX779
	XYrbtaHAUJEjPnUP1WKvtKDCFG4fC/DN/dCsKKXmetrEgsAwTEavfk+V+oFXblpt2L7mz/h0GaT
	qJamUJNrJniwGTDaa24HoffzIR9hSfjIElMnreR3NOEULJweDAy8sWP4TvkI7ta50tJm60Z+u/V
	LbvC8/YMCMosDEb2SMwdUuVABA2bu9eR7fUSDMPdPzWvdlAB01SnGSmd0zpEdwyvSzn2oc8OAyW
	h9M4EbaB62b/ZXTrN0+CKHJ5bKKOZspxf9R+kDR5v6FZ7TbPXP0iAUyXx9Plc+Er0ezGTzUzy6O
	6FTuhmnAF0HYUy8Bmmt1fcs0/SWOtA==
X-Received: by 2002:a05:7022:3f07:b0:19b:39f4:88c9 with SMTP id a92af1059eb24-1b5fe8209a5mr1084710c88.10.1796787080352;
        Tue, 08 Dec 2026 19:31:20 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm3024744eec.9.2026.12.08.19.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:31:20 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] configfs-tsm: Reset cached report blob lengths on free
Date: Tue,  8 Dec 2026 22:31:16 -0500
Message-ID: <20261209033116.45288-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <93394fc3-f6cb-41ba-9027-246b3be63f1b@amd.com>
References: <93394fc3-f6cb-41ba-9027-246b3be63f1b@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/8/26 17:09, Tom Lendacky wrote:
> Maybe the better fix is to not invoke memory_read_from_buffer() if source
> pointer is NULL and just return 0.

Thanks, Tom. I'll return 0 for a NULL blob before the configfs size query.
That covers both callbacks, so I'll drop the length resets in v3.

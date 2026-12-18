Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610324;
	b=0SQIQIu0ZfT4ss21ARiLaQoMmu3DypKkctP+KQTV1MTgGMbdInMRxi7Rb18cSPQ8SVl1
	 m2ToMa6l1/i5A4Ct28YU8GlLI+nvWbDG26ik95AOJXq2JoIyFJuYNC6enSmhXGGGhDnTM
	 /SLDN72ltxPs6Wm7rKa0CYGq+uvdWWYBLzkVefLi3HLXkZ24BwlymLuPx18LLUzxGIS+Y
	 7pgmWFS/hhSPw8g/S1caoWxP1zX2cJIrZ6YezT4PO2/ux3R2zXoCFeCX9XN3Xv5SDtEf0
	 t8PsOXOMVApQhit5+r+ZXDvZJbomIaZZslm8ZVR95ZEPuBRmQUrDtP+vAdLudgsUrCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
	b=i5J+EiL/5zQdrSxmmEXFRWXVWfOJgZR19JtR+zuAwmJnJjTI5pxz08DQ5+WNHIoHTmCg
	 JN7HqOoz2dbH2PX6qtE/xnkHUzgwI7AKEQAjbpNWt3rtJcjBnt1gqa7Lccns5NgPlu5Dg
	 OjS4l9GUn+XNqOqXvSF72g5lNCa//T/dtiX3mCu2Owv+B5vYTsP01Bk8S7JqiPRjqdkTu
	 R+JSImey1tVaqSHhX7nvpAtYoOqb7FIMFyvqiTcHVU+ECZkyQMfsishUDG02n9dXt++5U
	 k23qiE6XbvoDKzHEkQOGDCbq72ORT3j9fC7+0YFJWAPxxOQLLn6iF/KlGVz/kw1zUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Burdl+oM;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B33606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Burdl+oM
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567aacc198so362365666b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610322; x=1798215122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=Burdl+oMwydArlfDf3AuoAm1pLVvU8OGnB2ytTohvscjjm7Y7Rna9DHOF/IVmM8ErM
         KrMu8JN9AHz7kQGf0+tpER0DsWspWmxOryO0RTGhyCQRF+rk73+BeheUM+2J4OwPbWx/
         hqDADADGa9//pX+pSQHYuM6jE8vZ6vhFifyTBnj1ti+a5hYaaw8s39Dr4wGdS9Rubqv/
         EbDA9Kzr4fV1nJwvfjc5ndwiCFp7lcxH731PP+R2aLmsf7ngxwbk7+91DD3nXv/F3tCQ
         0y39LORgf7iBaSFM/qKrBmZH6fewKoeTfJ5ieCKD85Zq4i7kFrKCHS00Y06RelfC0kvd
         ChaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610322; x=1798215122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=doPtEClHvRkaYQwpgEdEfxOshZCateZLaog73iK9gn3RkO46NPUnLIIcmlcAJsl9QB
         pNG4IufeP32XdlB9grtjAMA3khjAjLMbKjfA5gh6cFzxzEFqKl7aL0lW+h7t+8xnt2oa
         TJgC/qK6z3+xQJnQ6FQx3BYTap9Ga9yIWE+Zsb15MQlvAmGkB5HqWiiN6SoA/DcjnhfL
         tTroX2Lv58VXD5bpkVKD9ubc2fmGeF29zX2YgNUl4wl71Isq0ZiXaPejB+M0bqip2gKq
         I/Yetur1pZ8WyudY8J2VWtJtNomd5CGMrn0f3YimBaxm9f6lzAQs+kNhVvcDkpM1WWwU
         /62A==
X-Forwarded-Encrypted: i=1; AL+hErGtsVYA1IYRPT4QYTGCLF9QUM6MRMeCkB7c2XXA+I7E5OWLOzz/DL84kmnwdW8way0pN60CYWdP0fpvGGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKUB6OqZovbB6AOD9Xk+UIwJfGs6Cd3RxIG7/WZ7/iknNUTsAg
	+dacXTrJQGn2/jjxJr+r9r6UuJThXRWXN2ta5pik70WiAlb7TiwQSQ84soRITI79rg==
X-Gm-Gg: AZFdTZfmSBIHPUNlrO37E6FPKvfHPkLR1TwlVwDfq+uZRaTcPQMWPt+rdbjAvr+ipf3
	2g8Po+BKGKIlrlTBD/po5O30L0/iIir6at80RVUBAabeO0eZMRafYzZmcOPm2IB1HVZGEIMOq6R
	OyGezy0O4oXnN9C+InP1iyqL8GRtXgGBVwgzctoBhnQbAnt8CJDJudJ0JTgElFVu2YnJlcyTNfK
	JjF1WLgdk+WBBp37nPHhO+3yVjmHFoRzEBU9B1NHHiiIhW/A5KcHiX2g5ZA5zosdF/aTu6JYhnS
	4HW1nW6kvYD3Qc/pZt+YM+Ev2WNq3vinZi4d6xHpNgCtFC+hMDvdXzPhwuWApSA+92H3reA9Cli
	BoFwrUxaZMKwTQ0X2SU/Ahnh73WldaOp86KmuaqbyF6HbaGhSgxWHqF+X0YBDSel9M9yE3kxSuf
	HHqxKqNG7jWx+8Ej56jlmeTUEqIxYZcUghoFwbr5SPjaCMOOzp5oqSLQkuUjI0Jw18x8sTYL5ki
	LOcYEYOIf60pFUvsh43Qk7niQBcUivU7ytcwNymbybSFpOIyNJ8EFXhhl4WVY9/ax6F4ycmv2Jh
	7wpdoXzp0bDqnWKHfskxJf2BQet0Tzq5UPsB4qvWC6Q3i80h+P6UrCtE2S0Vr60RNRScSkvtH0g
	s50SKAJLxaC2i0i/d/h1SwblLvzqV15oEdPHwD5+Avpv5PdowN+4NM0z8Nk0OrNtjqMepATKxZZ
	bLJzH4bfEcrR5K3a1RcrBJ+7dhGDVtDw5mKsvGJ6b0WAvVuVgX9Djrfk5kZiPshluML+hnHNvNd
	OuyrEwd4F7bJUQFLpR9m6oR5Ykca1xx1yalV48oV6JPzx2Qs6uXn0RUlkBE7AJy0JjxEoBObUhh
	H8KPgaeDFUPq8maiGM2JnDedHY0XSpD+wXk=
X-Received: by 2002:a17:907:1b29:b0:c55:8f9e:ad18 with SMTP id a640c23a62f3a-c56a37006bfmr453039166b.30.1797610322158;
        Fri, 18 Dec 2026 08:12:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm272312266b.57.2026.12.18.08.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	sven@narfation.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: replace a pairwise key in place
Date: Fri, 18 Dec 2026 17:12:02 +0100
Message-ID: <20261218161202.1403160-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114225905.978606-1-julius@bairaktaris.de>
References: <20261114225905.978606-1-julius@bairaktaris.de>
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

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> mac80211 replaces an in-use PTK by calling set_key() with DISABLE_KEY
> for the old key and SET_KEY for the new one, which ath11k sends to the
> firmware as an install of cipher NONE followed by an install of the new
> key. Commit 97acb0259cc9 ("wifi: ath11k: fix group data packet drops

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius

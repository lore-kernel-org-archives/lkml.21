Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585239;
	b=La0ipcmBw2nFXu2EI7Ral8mcVASXlVGjExzDuGg1bUWTnnVpf3si5r7RHtxm5ufRcSC3
	 /HQVxiDkXn8eB3NLiBW0FQX7eYt6byuiROT2zt/5uE2qWApHLhxyLVdRVBFNvbC+fRAIs
	 44/+d1hZpOeRmjOa7xyZq0N1J7zrV1Z+/IER2hhS9AOkls+3Ubdd85bj7dj8RaTv5TZAG
	 WPLJCzrNvpNkcxc46MuYbok0UXr1E53dYJiWJD9ydNh4YdeKV/vws8iF8Q+H448ngHJNm
	 +H5t9o3wtN56dXQ78V1mkHgeczXZNpEut/nOf5yjS2f/C/UNWhj8z0sdD9e6FWltXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
	b=yoi++BBQ6WcSCA7XXQN2AFyv867v5Px9GcO419yyO2snGrWTOo6gco+yG9ls/SAS2nWv
	 9uxz3fud3IJRr3KNDhWkWeFX2d69OvY9PDdpf+ttQOTJ2ec0WSp+MndeNt0KgEP9jCnCC
	 /LwPIXfXp0Uxeivg/5syCrsUTXQtGZ+Jyt7T8a0FZUTVV0L0BF7++9cPn58LyU3HLo/82
	 MzeDYxxZG7C/q3m/R2pqrj1sLvTqt9pCx3NS/0y8SHPjHTd4g90xvCrlEs++GHvVn6ylE
	 eXGtsHFB3IOBokNis3m8OuoAwAEEEv4dn31DcZ+9SPRplgChh6Ovqn9iEWGefjrg4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2tSvfN2;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED4C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2tSvfN2
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3806021f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798585237; x=1799190037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
        b=z2tSvfN2BsubUquTILBJtncC8YTxFmA+JsD0Hx3t1QhprHBtO8GlbmbgLdOWwDnnJO
         GcS5HJSOnRsRb1sxPY38qE5cQjhNSF46FusI1GXvQFxr4lTa0wzTBmuMKwt2+kHv8KtM
         roQBO7t0XHAb7wtI/vssUH2OSFRRyKFmOzjGAU/jw2eet4wrVrp62vqa6o4AtVCpE/4N
         BcXbp+9mZPnNGW2ETP6/GmufWokRe/ESRB8myScTkkTMGYo9r2CXHpueNu0QCrLdooip
         I8Ezp1T1xk/qgebBHe279aqtAjkvuoaYJnLayJLMNlPnXOMqIvxtTvKD4XlXlRYScbq2
         xtrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585237; x=1799190037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l7i9XmYsPpkDEss1r/P8bC/IeiJvmlDcD0+nLqFG4r8=;
        b=YBc9wFCSg2yVuDt1uyr2qqYOIVVvpDOt7CvH5GQ9VDk6Ro8m7+Mqx/QUrcXcW4kdQ/
         sS9l0phsuiFt/A6I8HQ6w7jmP1lz9NafkiLs7+LTr/y/awse4O+/wkNLaHTzh3PAm4B4
         3JeEIrNxH3w91WBz380RPc1TQdfyYj7yGTNyhArCA1HiOpvp5SxvPe11ceLqqsJLmDY7
         mufIB7aD/Knx9Y5cS3ymsLmBjzlhF+ZZo/rVSwacYoSpl8qELa8NPAJM/3E40/hyZcTH
         gfR5wQojaWvYCAP6Ymzbe/RL58CnAgst1smLsAI34f7zAJkmWR99CA6x0qTR1PHn66cR
         pVXw==
X-Forwarded-Encrypted: i=1; AL+hErGnWQMppnwIUcWQX8qLw5MsxPpdDYmhnt1xscPOu+2a0jucO1RMw0zFdW+9A2Ibkr3rMtGKjlG29P3ccBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJXqazrGJcd4IT+NakBjNu+vsW4PD5XX8JXLGbSPNYAyOz4r7H
	9IjXQ7An79a+okR+BL6/NPjVoZXYrtlB7+EsCz7PE9SoJnmJxdgKIgmv
X-Gm-Gg: AZFdTZevU/lC8dAjeoZoQBkaHTRnk0Gqzw2ZFMtRHSyE2pvnq+WL7AT1/bdlNPOGlLr
	9l1VGVxwfWvx0X0z2qwocBPj68SyyGd0rqmHW6c+JgcVb7E+DbW9AriHSfZHlLhkHwNIOvDWJj5
	u8d1QIZvJB6hEAmqYV5yim5HJpFJfbhNp15c4Ah9AOWznIjEnWJtAl0t+i6pmRkKOIDORFT2UD6
	755gHL8i+fmpD9N0FKTubNjLUCMpmC0kiBPy/ApyHfD/JiAfQjwiSBr1SJPooaJqaul+qnYHzCe
	NKCM6q2UKDUINiqd0Ts84WXYAnCrykjbsiOTAVWOB5tCd1xovGHmbTdrkRNyDhfSE8ZoP62jCi/
	8/GtK7xcYYjhaEFcEh5ZTFcV88SbI1NAqK8yVBg5KMVHiUZaME6EUacYap9JHU0wpVk95C2MEFX
	OavEFmbxQXevjywHwcEf4d6wX1V02lHSFPLSpQxkV1gKRHics9U7HRNLpYjqYSl37knMY3JAm0R
	Ev2v+wKAwGhsQfbWm5Ud2tGuhKR2VuDj96BS8ku5rlnm+s0RYyougZ25Nqr4FGH0mp+mZuEa+Nj
	PSdJQ/nYl7fQDdwOjK9SJWz/jGM+fxNMCy9zAnJAUNqJtP3hPKSxLZm1G6nfMaj9+zb8XtOwWTR
	Qt6eoKjYhYM8zBQ8xEJSVndmhAZ5porFDfI+ls5fWDzr0rcYULC+jVo7mjosQ
X-Received: by 2002:a05:6000:18a9:b0:4eb:8af3:f44b with SMTP id ffacd0b85a97d-4effe8b9774mr41391679f8f.6.1798585236769;
        Tue, 29 Dec 2026 15:00:36 -0800 (PST)
Received: from JakeStone ([72.251.215.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm68667218f8f.44.2026.12.29.15.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:00:36 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] soc: qcom: qmi: Don't read beyond the end of a message
Date: Wed, 30 Dec 2026 01:00:06 +0200
Message-ID: <20261229230006.521523-1-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229114547.322819-1-kernel@phwe.de>
References: <20261229114547.322819-1-kernel@phwe.de>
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

Hi Philipp,

On Tue, 29 Dec 2026 12:45:15 +0100, Philipp Weber wrote:
> There was already a patch for the decoder on the list [2]. It only changes
> the decoder, not the buffers.

That patch is mine (I sent it under my user name), and you are right, it
misses the buffers. I can confirm the problem with the message tables from
mainline and the buffer sizes that qmi_handle_init() gives them: with my
patch or your patch 2 alone, pd-mapper rejects a crash report that doesn't
fit, and IPA rejects a request with four or five of its optional fields.
Today the decoder reads past the buffer in both cases, and the drivers
still answer. With your patch 1 and Christopher's patch, both are decoded
completely.

Bjorn, Konrad, so please don't apply my patch from 21 December on its own.

The order also matters for stable: if Christopher's patch doesn't get the
Cc: stable that you suggested, the decoder patch should name it as a
prerequisite.

> The buffers of the other QMI users in the kernel are large enough.

I get the same result for all drivers. The only other buffer that is too
small is in samples/qmi, where the longest data response is 7 bytes longer
than the buffer.

Two differences between patch 2 and mine matter, I think:

- Patch 2 always rejects a TLV with a length beyond the end of the message.
  The decoder skips optional TLVs that it doesn't know, so newer firmware
  can add some. If that makes a message longer than the receive buffer, it
  is cut, and patch 2 rejects all of it when the cut is in such a TLV. So
  far, everything before that TLV is still decoded. My patch keeps this,
  unless the cut is within the 3 bytes of the TLV header. I don't know of
  any firmware that sends such a long message today.

- The new log lines of patch 2 are not rate limited, as the bot has noted.
  Mine are, but the older ones in the decoder and "failed to decode
  incoming message" in qmi_interface.c are not. That can be a separate
  patch.

I suggest one decoder patch instead of two: your patch 1 first, then the
decoder, once Christopher's patch is merged. I have a v2 with the same code
and my real name, as the patch bot asked. Its description still has to name
the two buffer patches. If you agree that such cut messages should still be
decoded, I would send v2 and you could include it in place of patch 2. If
you or the maintainers prefer patch 2, that is fine with me, and I can
review the next version and run the same checks on it. I won't send v2
before this is decided.

The checks were done in userspace, not on hardware. An AI assistant
(Anthropic's Claude) ran them and drafted this mail.

Thanks,
Amit Bashan

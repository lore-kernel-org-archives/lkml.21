Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214143;
	b=UYzYOh1QJ//nitpAFHGuUSxBSVC1Lm7aXUC65V4wA5hKyrWk5XicVPDoDSQwaAFg5yjm
	 QhkiQadUHVfmcGqparY081dsD6SeA3rIOC5+jF0Fz2P5j22/Tu78wHn4MOx6SmoxfEyHe
	 L6cUggMWowrWzQ6IVJHlkds3o00fm97r0knzQnZdEXgPncA7tRvMNqy5A1frDw28bikpe
	 b9CJEZ6S4EOB7CC/Um6CqqcfQvtQqLQEX2tArWECa4sr2g1YlrpGZcBjPwwBB6Xa89IZx
	 iQ2LaGu0ThtbYq9OPhjwkhkZVrjpUbtZ9omhv9x9jMi2NvLIE2r+aSg1nYMkMoK8YGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3/ka9WpQ5SERWaLT845W1605f5YLYygQZ5PevssSWG4=;
	b=G99yZZEn3l8hpyOeBMkvoxDwDWcE/X3uyA/2NFuMqB4TjCql7/zVZrNxlTCwNxyr25JI
	 Q7JjhZwSOadYXt16ogvutjB1UjzCkceup1fDv3C6mww1QLzYc7gZqy/5Vsw1l73L1qtxe
	 Q70ixWUgP1K1xZbPlrT1jXPpNKAJ8jBM873n1Jk6ChLCUh3nnSKnVXDXXR6cS1bvv3TPP
	 HDK3zI9IsCznLIQaSNdcLFhwx6tYb8ztlgms/r4HuKVclf+PjFq+i/yIeXA3h2EcfTsMc
	 CJM+q94ydgdYccB0yi0yvj/WK0vdMWM2io3tuTjJxJE/vLxNx6aL9Wbg8B96FxWfFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVrysDIh;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DE9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVrysDIh
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-864199c81d2so1563508a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214142; x=1797818942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/ka9WpQ5SERWaLT845W1605f5YLYygQZ5PevssSWG4=;
        b=UVrysDIhxdR60EwvZip3fmSB9bgyCvVRQcdmF1s7x7aaPxmU1pX38Qljs9B4TJaehh
         YigV/JwpDb6mg8FHbC+Q+U4VtodG/LDaTbM5pwwP8HSduVi8vg05ubKi+irOXcO9nnUw
         rmnWVTdzyF4P+8WYRmj01biNhf75KOx2AS8i1SJ4+Cp+Jnrl28GFk9bpRU11yQq64yW4
         YNcPhg7z3UnqwQZQZJwUtKa0osQSk+3xbsMyAjH1yYXrRLakqTnN4f8IyWDkvTvMUJN5
         KJpiHhAljWKcEBZdqJ1vcKHXh83NgwsyUGtZFeY3l+KXa3JxSAVkZQ9oCn9pZB0Ze/xc
         jlSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214142; x=1797818942;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/ka9WpQ5SERWaLT845W1605f5YLYygQZ5PevssSWG4=;
        b=nD0ARdQYcwQNZUkm/kt84jRndK5b7wBIwGl6rYiv9znvr6sWRDrAoDkgBxrsTJl/ra
         G3A+CR5TFXuQYkZ/Cpt1gIB7t1jZi7FEruwaJUzka/p+KbfB7KM7aeVQXFq9w6w9YfMa
         HSAIdEmq0LuOKxjmrVBfvaNiLjEp8bOR5AtB3ciLQgMNY08o1JLJ9jDWoNw5dJ8I6fo5
         stzAHzVEhG0z48XXvqbCG4D725xEZnOKdKJoiOthnNU08pO259jjcRca68zTRGLm/Igv
         BIp5JDlHiObU+EJD58QDzgzqSxWeU2iCHwhFqqN9Jvyan4DP5RWjt7N6+0ufWdKorkwV
         3gxA==
X-Forwarded-Encrypted: i=1; AL+hErGm4DgTGgOwW4QqOuKi+PlTOQfek0xmEcLaH+ZurWuhIsNqermr2gd0xp44V+rLNRShavodvkzBYe37IDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7E/NnUGN7ZZ6nxS/aiT1KPigOqPntmDP5mI3XmRJvXVuwvRPv
	Xvo7zOB+MBK4brHCpH4CU7+nuM8lJHKgPDlf/L36tjE4zVFYTlfyCZieCV9WcA8W
X-Gm-Gg: AZFdTZd5W8Bauzehh69p5tO4rcZdEcHizGA2hCv73ZRqVWTDAgSFJTPz69XDBA9o1zo
	prCol4VAxjCxvMjPq7TRZ6c2+Nm+Mdw3ddawn5gQOvfxvLNEDgInezptHW/3zPDoQp/JS9VeXib
	vyUjMth+ZzOWhVYNAV4LseKMQflHdH0p7tsrosWj1RpYFD0z/p9SJCbD0K+LRZOLInqYXgYmJIL
	dSVgHdZ0SrUjhNwbv+KZD8wyoC7B1AhwxNNuz77Olj2wVLu1XqnL5SVcUux6rg50bsIPJXQTYV8
	DMEwM7VeyFndoEOunk6N4ySuQwECLQ0vdxzD5M1r0YBJ2aj253nqWR4h/6czKtCrUtFz+FVcBSe
	eBMolTLI/ioBZumZxXTmbDqKv4EMy8jivRICIc6IRCnIPR4Jb/3rXeVLkKTSB69RBBvPWDMFeMA
	r1EXo0x+gFUeb69mokSMNROy5eSjGcFgvkg/rhtagrlgVCQYhcf4BOkSu4EQK1v/LSdJgrcXPm6
	nlYhsgM2UORT1sNquLNKnms8Oxm5urCuABWiJiQTn1kB9fuMYnXrrt19jguhP0XYCCZd63YlID1
	IqxqVgWgFfBV29IuH25XFwSC7+iFmDXCPpf+Mhxb1dMldFg3NdtK4Szg08EEcWFxVbtxYBa3I85
	WWxVS65eO8dsP4zMBZCk+4mXn+laTnQ==
X-Received: by 2002:a05:6830:2303:b0:81c:a6c8:8a65 with SMTP id 46e09a7af769-86474fd7959mr5669834a34.25.1797214141956;
        Sun, 13 Dec 2026 18:09:01 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fbed49fsm4582773a34.1.2026.12.13.18.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:01 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mailbox: Only reset txdone_method to POLL if controller supports polling
Date: Sun, 13 Dec 2026 21:08:58 -0500
Message-ID: <20261214020858.2366868-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261103164235.1.Ica21c7a396cf407fca02b7c0fb3a16150feaab90@changeid>
References: <20261103164235.1.Ica21c7a396cf407fca02b7c0fb3a16150feaab90@changeid>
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

[1/1] mailbox: Only reset txdone_method to POLL if controller supports polling
      commit: 8f11f303eeb5

Best regards,
Jassi

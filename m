Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562298;
	b=Cd+GS5UEOe8fEMR1E4rjhp9hxprV7+Vvwjicclt3GQ8MzLyMAvQB7AiMRtqr7owdpFXp
	 VgBSqzq56kNTGDlOsjdW+GSMt9wHswZyVz5YK8ecvR9R8LSQnwjJUMrk37Y1HxDRT0PJa
	 r9BHlUqe46wB1jIOr6NtyArNZrXyrmhF9XYbyU9HJDBSz29k/WtojIJgY20cFV5A9QXX4
	 VdhxKskgRJmoggPqM8MT4GYCvcBT4BD7wpj6y5sm/ryLUqTK0J70lkMlg/BrG88MCurlU
	 xcLwYOxX60G2PnPod/xPX5+R+kUT24VGvNrgyYfKoA7nnfMh5hrdY5Gg+sYVksTLEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=JWgo6MaFDhKpzjuuJ3kE6j52hwi7IKD2YazqJsjV+07rFffYcEglk8YMzbAMlmAfjYFI
	 wY6kl2BRPmL2TC9obOGe8BA7qmrW0Ccx4pUbRkFyRWY/HwIW7K8glnBgm3oaeAVg6MX/D
	 uhkPDsl1Pgizp8yKUgjnLm3jYSBS7syol5wW8UL+r8pO5CKcYHH8faHG1DbohaqArCBfz
	 jjGPPiy3QTc5NW5cQP6BuTqv6kokDvJioU8T3q2Ok+/IED8NtrDFmc9IJhCMOtmpvdmb/
	 iSmhWHKezZPCPqCdrkbf+ezcMT3FbFhqijhTpfEeN9Vdk/C4CxIaUzFNsJmN9BKrBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zk3VWJqM;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745D8606A33F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745D8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zk3VWJqM
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5df1f13so2884679c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562298; x=1797167098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Zk3VWJqMMAldtYeDwpoe4PY0SxsKbFv9jYE2abZzRcVFt8cQ0wOBxemJHnho2SSsLt
         6vXZMABxUSBb2WFJ8ZLLM9MhL7RqYSeTJlqo4pLetiSKjNv62mGnZ3ykFyUn8jECNsbp
         pv3hdtPYedYwKZaAbMWIXfA/YC0JcsRWnYO0YCNn5gLI53X5O8PHC3SU3XkmpAx9dVH+
         dx5aP5R1sZyqxRnVi6fgJvMwG2p47gT9KVZf1Yd0yTBDL5ffSsMItoLXai/1PjjmGtjG
         If9Uc8fBD0lmUcO0utklFYgk9Z9oLqZc+R6I2Q23eCiqpR9hG7Ool+hwdiqk91F8ZVnE
         QBDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562298; x=1797167098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=J7fJke2ryRWzrw0XJkaFSJ0xJ3b7cc0MfOxYmAsgTrC0tYsxp6Nff9/rn3CIfjf3Fu
         R9ogBTi3vQlnrhBNa1m7TfDT5Uy9LlWd/m2xvpbspUvqRazpyJ7w2SARHbn3HRDpywML
         eCaRXfPyFtfrDhbFeEzpKfua4kWKs3UokODETVJoLSb+Bs/Ipb3v3pT3ssOyXlUdtY4o
         jRJi9K67ZMTH53EzTVWKCHs0xM4EO9yEmKRcFQ3EiJU2msU4EQrzKcqQHhfcnWAMv32M
         Gu2ey3IyL6xhMqXcPglNcybB3KJzkC/LGiJZCJUpqZ9DKNJ48s8X5vnwenYwIguMdRB1
         fy8w==
X-Gm-Message-State: APuU4Z9Bv5EJijHA1l+uKcPCWSmCBRr116RA93lQ/YWxOIzDd/vg3zIu
	DC8017pl8SlM4uptoncLs+LKoSil3GiqmEmlWvQSNGmRhAYPg/l+9Hp1fZK5Zw==
X-Gm-Gg: AZFdTZeBTYuOd1XSCmeiY/lP8A4TgKo9HVCzYotSHnRSaEMOMiddapyCCp4sLsbTIGM
	qLTyGetzbqLhkyU0fVrrrDvW17/cMpBMFJYWzd7yd7s4XY9QBch+QLPwBfaBTfNxuwxaDg/ovZ/
	VSRT/uqDxbUM3AAeFxcW7NkyWuYbTcKfiADkh/FVSVv4TBUnzT6VRYiMsh/oA+h0t25uUd8a2Mo
	7quN4pI3LO9g7gF1qZ40Peu/EWw5jvUDXq2vDjitBhbg72RFMfhyO/NDfWDlOEeV94zOOFdIemr
	soFQI+tLjq38MYTxacFF+23+DVirLnXL6yDXv1Dr5zr3LMRpiAuzrodNV5vvNdrW6R3nNHlYDdt
	3yW9n/WSJCP30Dab/PoFDX9sfBAGMt4Utd4ll9ATN/i8vDjY2C9QzX9IfjR77xcvQqARzx/zEZ6
	Hg76DdE8aQK41xTBOnB1SntMsbP8QckNLyXBoU4JAAXuKL0HVxcFVUHoROm66deP4T97sy3vjDG
	N7aSCHaNglIN8F/swfAGSEXbwh6apTr2Ly0BdDqmIqQToE5v/A9i6/YgR5DBZ5r17TY22REAOeO
	II8rwdKg57PiUpSX18UdOUnpAWntc1x10sN+Qe/s767urXebgQ==
X-Received: by 2002:a05:701a:8453:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1b5d711f13cmr7284337c88.18.1796562297435;
        Sun, 06 Dec 2026 05:04:57 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm28268508c88.0.2026.12.06.05.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:04:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: Use readl() to read PPCTL register
Date: Sun,  6 Dec 2026 13:04:33 +0000
Message-ID: <20261206130433.2597-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87ecbusm9f.wl-tiwai@suse.de>
References: <87ecbusm9f.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj

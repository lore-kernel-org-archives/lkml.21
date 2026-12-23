Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059259;
	b=c4QoowARZYy3/oOvuuK2KLE7JRPk5xaQCFheMZf1w8HuyJGNqYxJsCDB0PbGN93YyVjD
	 UlGUFkq7zrKybSepS4sXbrrfydn+91BS7cWxYxUckAr9ujDwpO3aZj4tz73qS8AxpjrH9
	 wPqoxmY6Q9xcx5Dqel7MNhymtAlrz/iFFJaqqwRJMt2QeWu+gAXTSPY1+es03U4Hw+5uU
	 FJO/pUfJTQF8Ei4wKkkEGEh5qurhQwZRF7WvnJy3mZdNUdkHDg+8G1/BLuZNolXf2sjmO
	 iksTtdl4hsijvxfL1479DUpq0+bdeIIm/2LJdBqrLkFVrnyiUzdLbzF564UuccQa5rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
	b=5L/WSc9vGR934aOF/GH6HvKS8cpZWbXMgSu9Df8o7NulZrM/sQC/gXln0OzDJ834V795
	 DT+s5hStuUqb/b85j4koytcQWOuKs0EW25hYuWIyt/8MXsvPDYOrJO+PYtFfBdMPu0taO
	 2QTT+zsgO0U4OpZaxP3wcT+zH2hGgmXkeRiYVWoysySUa7JZMGQ7A4HI0GhJHLt9pbsfd
	 BE6+Yzq1TxzLvSRpRjfiU/UUoUSCxrMJYCmdsYYcqBygR4irBObEjOLdaBCJGJpa91CIH
	 W2zNl1AJ7ZG3tDarNsNDFmnH0LSorOAUaGDxihpJQ50wvtuxBXGkNw5I46cSnbKgiJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgHZZOqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C89606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgHZZOqS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1052488eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059258; cv=none;
        d=google.com; s=arc-20260327;
        b=fpyZarJoBEw/euu6hKbonJfyuQzSLkQykSdBnaInNi1r2aGPnwbqeRMc0JTsSDj2zA
         LIeD5+KVJ5Jlg45fI7mAyOgFThkdwAx/wmMnmoQARoeJ1cZZk6m0SiOxVxt9RMJ1u5OM
         j85k4BVWpemS9U1RuZ65dtKMt95IYk6bs9k+24m37It+P3xUhTYAbijIrhd4/6aOMEHN
         ZkogiUmbU/+AoH3zlsJNWUeXhh9mHYGBlBg1qL1eDMdBp9ogXI+958eQF0mV4watxE7p
         TViHBPHQILoMQSZ/6aE/2ot4nbkqqwA8dgxCxicGj1cr4M+MVgtCtBrNvglnzfRUJWGg
         +3GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        fh=gsVQwdCwpB1K9CjtFaGBgEhXEnkPD8wxGgEtrGDhMnM=;
        b=IO0rH1u9klPrG16Bnj4njX3AObZbxNp8gRFCPDqn5vMaRVPkvddY4YfK74+hFobWJl
         CYSpVfgsiD+tuWl/wBfo0PsLs4xj6tI4C2ZsPc0S8J0/8gT+f6bx/dvGsrs5WSk8hlu5
         EgxFcc61pGVzmKhCNaAJ+/q66Ud4mLD7vD1uoUomiJfzasJi3jXBP6JZ9Q56dJrUrlow
         9IsaG+oYj0kdI7v6v3zLg92HyhsFxZASqkLH17GDRLW6Hcz5OKD1PXQrXj384Wviopgm
         ls0YepnxVc8v0n39RwISNidV250osksbItLToNIZpGx/lLX0HX4LlXICisuZtTS65wJF
         edIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059258; x=1798664058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=fgHZZOqS+wX0YzHYm0G/lqgYXA34DeTLsG2glb5UPN/pBga0EcRdgfBt9dnujIvrEo
         xqV2EeoXzvGH0e83XZ4TgUz3V1tWxQa8Gwg5mr0Y0KyHF/R61k2lI4YkW4wwbtID/+zh
         Gn1LSrVim841yYWz5+sQYxDgHNSmUWgc6Vt1S66RrTuomBJO2cALXqjZoHr1t+ww4QX5
         IZqkaFgVKUQIf/MAQ3QcqZAn0zaqbYJjgIl27QHskF1/groqL38BSi1epH1/pgjtldLU
         hvi7sP+Sj0aenmD3TSQRTWAu1MZGKOkVSDPnoS9ceDGWtYO3wzSshiVty9gKDeUJC1HH
         el3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059258; x=1798664058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=G6j2STaLG/ESnqTW6V34fn1EJv6EBdGvYkWgH8IW0zzRK2Zkxsb81UuOyZqweUlATs
         oTjbaHLmafKcp+vXac/PRiTBCw+B7gJZOgryoj7HyaUdJUMw23v8kQSD+ITUq3Zgwi83
         gqikVGS/r8tsucMKP8VOonzR+A8Bim+AyH92IOzIHw40WhM0gW/JjOTu1XzmywaVRWGe
         QVKJHnJCcOU257nIawOtI/NrBjg6UxFbJmp1BM4KebRs0ck5Y+qajV5WjV6FVBkOuS9Q
         LQXdZX8Sk8cX7ZGVUCXackHNQoMQt8q2lImUsP0C4Py7eFbhcCIWlA3Dau/iOKJ02zVN
         W9zw==
X-Forwarded-Encrypted: i=1; AL+hErHfcIg7Fp5Wt3LQbKlySwPSLeBBVcXJYxT2DmiizFUN+ZHrjmA5/hagglq5NNYW0lJLci1rp7kB7ZuXAXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGA1Sh+QUuqqQR5Lls5AJvva9pqhidZBtB2sHuEwPsquJa2Y65
	cQoMmQUL0ScvzSGt/kmO8mk5wIVVvSqSrIB2yNSTDFf3eNgnzpZOLVhqie3S9iGj+jICf+BB+eH
	qglzMqrTAFhZlOF/gbMhYERxYa1wzJDE=
X-Gm-Gg: AZFdTZeuf+4siNU7MicOYt75iuzTOPwlHqI6XfqcoItxEKV/zRitghr5HnbXDzkoDM3
	/4nrTBr3E6q/tjsfGPYMoY+2MQt1cBHa6qaHUqceMDVqgfDjFlfCmE5Enf5T4kNZsNGAqEuEmg6
	iDnTNUCG+ytgSQzL5GIyU9D8y2vHtvbSGrBv27BGA0soePY0lpggbtD6lbLcRwbp6yHuP2SMEo6
	JHrIpCbwyDIf4I/5l9jNFlA/ZJOhcPrQb4QLKdsT3L7p7axxb4lvTw3byELXed7RhBKccVdf4Dz
	gWGfVRchjZnyYZQJ3B26GWmXINDsR9POhyB3oqrP/CmBg2Xafphid9yrWDpR4FScVWc/BXd/j0p
	viHm5f7n6ITRwWSiiDMEZEy4NCV9/kze0xCBZwsy+72UuZXCPzUs2qav3
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id
 5a478bee46e88-38b27aa673amr9245508eec.24.1798059258207; Wed, 23 Dec 2026
 12:54:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
 <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
In-Reply-To: <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
From: Francesco Francesco <francesco149@gmail.com>
Date: Wed, 23 Dec 2026 21:54:06 +0100
X-Gm-Features: Aa3M54ozTiLLWXOokCnFdebPD_HPsGvxxdXxJ-n3nUQbbaP-ZSz85OKSkbH3Bow
Message-ID: <CAKUCg-ZYi61BsH-C8Oqd43pqx=gm3zkwNsxSeGfmkoDznn6hGw@mail.gmail.com>
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of a
 page under migration Attachments: clear_refs_migrate.c, fix.diff
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Tal Zussman <tz2294@columbia.edu>, 
	Paul Gofman <pgofman@codeweavers.com>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, thanks for taking the time to read the report. Since I have zero
experience contributing to the kernel, I'm sure it'll be in better
hands as a Reported-by. If the team is aware if the bug, that's what
matters to me.

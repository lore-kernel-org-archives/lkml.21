Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898445;
	b=zLLoymLvHGVnClJ9HKTa2xXzPPXkmbcsCY6hVN8x5MHjqaMA2BAhJXJTDwFVsSregWfA
	 si9nl7gjTpSgJZMV8128r95pCTebCy+VD58U3O4PeM6UNq7ablwps0TLXTbNMKTwFMtP8
	 /q1dKQBsUMT1iloilr1d+2C+f+oYqMikBM4e7UrmPAGKaCz55CSG7+D44bS8CmH/0CWXj
	 pj3pXNvprLwrBTZrruzhNh5AFzHTWi2JeIvoIHgK95e+Irx5X6E4j/vzLlKT6/W3ON1al
	 UU3EV8HF5zVOHYsVuvqeLkuHi4OWGEe84fX8MABc3C/a4LL+L+9NtsYtzrne/AD2kzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
	b=m0Lyxi+lpxsBep+4YnMfAEU6kvOgT7E6A5F3v9YpEVKTmSMDo8A1tJrxzhA3omYotka2
	 nCkLF6Iev7j/mR3MIsvdX3vjK8s2Ipk2CzHlaVYqulV+fFcp3Tnw6qOHMA/hLP+igguXM
	 DQ1azB+xQdwXUVuq5S89wKrmnnkXYlk3IQteXjk2Sp0CsOobKEx5/39kJXE5waiO6iLaI
	 Kuo2LRLYjEfTlC2ceu1935kDho/APHdLAIWKzSTsGrI+oTT5xqdyN1Equ7YaYtCGwFdm8
	 Py8I/pzlcRbOIQ4dtOoQhWAn4ccK73l2QHvawiAlUtC75+yikXJ8CE/8owe9AO3NVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=AC3XNUOP;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82456606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82456606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=AC3XNUOP
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so856226a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898445; x=1797503245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
        b=AC3XNUOP5htUDFUx/DtuvfL9JKyoELFhnix5ylHqB1A4Pzl27JdcFRTHazpdJE3FJI
         HVBXsLwtWSF40D6dUG9oplRl2KCxKkgTQtR+L5KkoPy3HgghI/BFwlqfXitHPbhKIIeF
         Z8jIM3f1h9Qqe0CNziY35QCLtTLfSAQ1l/0+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898445; x=1797503245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va1LrMt/FOK+z4IEBdQY7nrnG/0gBRthyt+Cuu+YE3g=;
        b=06J59AZttFhJDMYxgHvYeZ+kmZ8P7IQDQbg7Q4AoWv9G2wILSMWhoFDUsplGTZZNOr
         XzdG3Cvs9LHtODnKsRXnhaLsF38FPrK1okbbSW1s/Rac6yNvO0vj+1v8m9Yc6oD+j3xa
         LrlzRJDQqZwSazru67CGKKil5OXKwVNAVQnfoyOrOWZWb8A9Bh0EWIqlJUxrlRC2u+xy
         F16eJ8X/YDNZweTbkACSlv7IC8wRzufudLl+sNBsRdNBIbMu/yWg7sTuszjpysAhGKyb
         lStxDIyAqrEHvnADBicbPmDVpexy0UxAR/nlkpYVoiqbjhD6o2+Q8/YOAQidvxoewf4S
         s7dw==
X-Forwarded-Encrypted: i=1; AL+hErHvd9HJ80VoLglugZGOhC8/fM+82yKJfj1Jt19HXAgF9HRyiby4p2QGwIB4Kk4qZ3MNuNjR6/+wGIJfjzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH29yN+S07p1eA94/syc4/7sWhaeucqQMNi4rHCRakiitcePxeQ
	Al5lsQK7DLp1TQo0j7ELBemAQruDX8Neo+q2w1MtqysHBpWywliCsP2X9BLKlp4HV6g=
X-Gm-Gg: AZFdTZcJ6hdI7F9ftAn5gccldJ2IgHT78zG708n70z27YvjhFtDiWsBQjW/LmpMl2ZA
	9qwE14JoSRDqZ5Gt/u4e9hE1gssmxgkmxicsMuDp41jKkZdqzm/7K5NGs4R3ylO/1u7IaMjJPSg
	Vn2PEs9bHJDWwnRGMJLqXkYxEhy0L4wgVMEgqMx84h6ute45yCXJV2o+DZugYWNGX1Jg02fdNn3
	kaGqsbgvtRxic2kMacfsyQIkBDQkU5KS5TAM/KZdZfvny2DSJFcw7viDXypohwCstrlKh887jH9
	A40WYYm5TrlJlxsyDmCv1YPZ+A0XkSJXC/xSI22r1lBolEQFoLre4OCl6nMwyM835UbdCNBErRK
	kNIt/VUjw+xVQXXLrC70219j6e8ryDy7rZyrJ8VvDo0TYWzF97lb5OXSHr13S8TClFYHt5Rn/TF
	u+Poe5q2zobaYnpv7qJaKWXHp6FYsKxOaobt0FfpXDNu6cuv0A3kPFqA/H/H/AHgEjWKv7xzl26
	CaaosS4/elka/zwrzfjl8pfaa6WScN/1FllAGUyl5icLf/CLv6YM/+I7H+pdz6mtRYYH9EGRlvj
	XlCDyTHaEkMa7Bvxw0Vy8+xiHcJMcKGz+vE/tE4zPzK6HrLQgGa/Cs/Li+/AUf0xSPCKW9E=
X-Received: by 2002:a17:90a:709:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b86f370f91mr3714486a91.13.1796898444930;
        Thu, 10 Dec 2026 02:27:24 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:24 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>,
	Paolo Pisati <p.pisati@gmail.com>
Subject: [PATCH v2 4/4] m68k: show the 68060's PCR in /proc/cpuinfo
Date: Thu, 10 Dec 2026 19:26:44 +0900
Message-ID: <20261210102644.3643649-5-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210102644.3643649-1-daniel@0x0f.com>
References: <20261210102644.3643649-1-daniel@0x0f.com>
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

Add the revision information etc from the PCR to /proc/cpuinfo.
This is useful to confirm the 68060 you have is actually the
revision written on the chip.

My Amiga A4000 with a full 68060, revision 6 looks like this:

  CPU:		68060
  MMU:		68060
  FPU:		68060
  Clocking:	49.3MHz
  BogoMips:	98.71
  Calibration:	493568 loops
  PCR:		0x04300601 (ID 0x0430, revision 6, superscalar)

Tested-by: Paolo Pisati <p.pisati@gmail.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/kernel/setup_mm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/m68k/kernel/setup_mm.c b/arch/m68k/kernel/setup_mm.c
index 41b595256ad1..8460328cbace 100644
--- a/arch/m68k/kernel/setup_mm.c
+++ b/arch/m68k/kernel/setup_mm.c
@@ -451,6 +451,17 @@ static int show_cpuinfo(struct seq_file *m, void *v)
 		   clockfreq/1000000,(clockfreq/100000)%10,
 		   loops_per_jiffy/(500000/HZ),(loops_per_jiffy/(5000/HZ))%100,
 		   loops_per_jiffy);
+	if (CPU_IS_060) {
+		u32 pcr = m68060_get_pcr();
+		u32 id = FIELD_GET(M68060_PCR_ID, pcr);
+		u32 rev = FIELD_GET(M68060_PCR_REVISION, pcr);
+
+		seq_printf(m, "PCR:\t\t0x%08x (ID 0x%04x%s, revision %u%s%s)\n",
+			   pcr, id, id == M68060_PCR_ID_68LC060 ? " LC/EC" : "",
+			   rev,
+			   pcr & M68060_PCR_ESS ? ", superscalar" : "",
+			   pcr & M68060_PCR_I14 ? ", I14 workaround" : "");
+	}
 	return 0;
 }
 
-- 
2.55.0


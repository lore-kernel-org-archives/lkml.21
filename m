Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118882;
	b=TBSRQ7W4By0NjUfZhAOkOFGKCHDwRXwvjvs+p7FUcfkVnNY8M6mmEMMWP0s12adhJ2vG
	 I+KM7gZSUzvSwTZjEKXjELCuZts7V+e44arBWXgVQ6Na7DLJMiZIVpSJLpgh/NISH5vwY
	 8JK+N4OJ3mLQxeg1wKKvSGOc3yfX+zflDKrXVUPzKqac7viApiZVqQTzjxqKyKMVOY1rN
	 +GwHOk/KAGeMLkCDDHaTbIpmqzNk4Dx6duSRsiATwEyfZst6aqq5DfXmQeYHS3qrRgdyC
	 Qxzd3VScNR/ifvPE12u1GnqGz+2dgLAu/xIqE/rzoiaDDXr8uNm8f7YgzMaTgO+UAUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
	b=Njf5hu/QskoBxnjjYbX+S7nf48iWTzSaZEdxxsziP5UTvxIElpRt+tlJe65XAkRcmhtB
	 TpHpsR5irNpESsuWJqYsybSihE6HCbO7Gc7dDHBSR7PamEAL3XD412b0PRX0Z8gS4BPEg
	 U/avmj5Z44FdvelB9P37trgVesCdO71JGeqquo0c2pGdO8EpsvDqIQBGUXwiFnvEUAcV6
	 aHiM/ZqRT59c6rm0ELipa4vESkt3xi35fO1CktzL5M8QAu9wbwbza+hFzmLlZt7KHNKzf
	 JZq4eCdPcZ4aukwo8wjcDtRoDOljSBBz/8A1IOp1MpJjQW0FqKxDG/jwDi+am/cBtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Kcet1S5o;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A79D606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A79D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Kcet1S5o
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so5251937eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796118881; x=1796723681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=Kcet1S5ogaydrbnmoc0DWJ74s4v/sW0Oc6Xay3wd+cAPh+pZ6rlsLSYj9zKklEw/CA
         8dwSE7SlWgGb9Yf3I8SmUmouL7FeR3/PBGqqCX4a+91pieQBL/8YoMsrfg2ZUEndObPe
         Rkfj4xaVzr3bOIN9yJJuJ2XHk/oeWkPVYKVa2sLW/SJ7HQSlhOK7syTd1pyK4SrQiUSm
         ldJ4Dzf41AViO0Zvh6c1mDZgB2iwE9+NFrFK+uIC5jtzXoVjlxlTs0F80byBuNhtnTaF
         QfU1o30/1OEGJlH/1/EtHGBomyP/+UjP2uj8HpHiK/jiIof9uQV2g7xXK151OZ2KDIJp
         tIew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118881; x=1796723681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iyoEpZRCOqrDZp02QwHPxrbeyYqiEBIRUknRoANSxA=;
        b=K4lv3bG8/bgviJdnVDGPWfnG9XA/L/fAcKTkn8rDcpWWwMBqS6daR7yMhdA1CXIOHr
         PJ48v5o+RQAgYaMZFT6BWDOqBXJdFqZzmYeCb4ds7aqzZKajePwRqHxhilH1PIgW2Lmw
         Go4FTe3wGVrN4re2QMjCXErjxs3ydUdoMfxMM0o+UCQyJodVq8qkalO3wwGIkF9XPIKj
         6aEsI7c5SgLaLZnm5k3QHyEo8ZpXxCobbk2XlpTlif4a4JA6ecDjxLBfobiViR6tUrIs
         IOeyJ937KvX338X8JtWjM9pJx1XyvSeMssJBwrd5XuuJ/1YHdnE8ECEwkSQeR1Z2lJxj
         kDpA==
X-Forwarded-Encrypted: i=1; AL+hErEC6znJBxwxgfBv7qNrLjTQXBXanf9bho0zlF6uxc3vAKNQBsVRIdunM3VB2lbmmtrIgQ62elqyu+utJJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JMcvm1LZPZ0hsgkitpftG4axTHGhfptEiG4zaO1QgpZkr+qv0
	hjUxmW9a3p5zr8cBWoTF2ssXMx031MI6VpVgyvgWdXymsO2TJlDLzyNIJa1JuiNK2YY=
X-Gm-Gg: AZFdTZf9vS9MjAxrW0uQwN5A5NIyvD1wQtmPhc3aSxSIEoI3+o0+ok0K9hbK+B7oZ2c
	21cVRjUgYKJ3G3TIHP0YXpg0CgQvJ1pv0AZAW2aiPjKx8S0senM6ncfE7JjVzWmsv070qHZeVT2
	npM6ZTwKEYyPU70BcP1JICbZ5ZCWw/4/3IqFPrDP89vP9BzjIqCzq9H/PLsGBPhC9v+DgG2sp8A
	f+SXJJZjinib0CIxNINXXkZHf1VXyItvWbZ2f3KZH8eF6dbfiKQlQ/uUmE5rrOv0OQc4aJGePC6
	4Vpoejp3zcUcNNZWg0em1OKEaIsxVn8JAp36uYhKiC6R61StH26HrWMEeqgZ7PrIStTruSBq/Tu
	2dTJXFZCpXLtLGYS5F6QUCS96UI7MDcAJnJ9whM4mFzb87ysvEZMGxZcQR0WkXYb34szFlbgLva
	jhX60yFBSOBHe2tIySAE1USYecfkf7hsSidmR59qZ2ZhuBKPaj6jRwyBERpdY2hWL0Zwv7D+pci
	iVuuvu5bcmlxWVkKzWW2qre65vR2pxcVv0YOlXwd5fXQGxWeT+X4Um+fIevt38jf1d3aRkyzkCG
	Mmqh+szOTWrWaLwHYufOOa/+DETc6u5jmeztX8IFnRqb
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr42037701eec.24.1796118881150;
        Tue, 01 Dec 2026 01:54:41 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm33746862eec.27.2026.12.01.01.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:54:40 -0800 (PST)
From: Leo Liang <leo.liang@sifive.com>
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Sunil V L <sunilvl@oss.qualcomm.com>,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Zane Leung <liangzhen@linux.spacemit.com>,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 09/14] gtrace: Add RISC-V Trace ramsink driver
Date: Tue,  1 Dec 2026 01:54:36 -0800
Message-ID: <20261201095436.1913501-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
References: <4ea1823645f6841ddb551eb9a7bb81bd0879e57f.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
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

Hi Mayuresh,

> +	if (wp < priv->start || wp >= priv->end ||
> +	    (!wrap && wp < priv->prev_wp))
> +		return 0;
> +
> +	if (wrap) {
> +		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
> +				  RVTRACE_RAMSINK_WPHIGH_OFF);
> +		src.cur = wp - priv->start;
> +		priv->prev_wp = priv->start;
> +		/*
> +		 * There is no way to tell if trRamWp wrapped around more than once. As a
> +		 * result priv->prev_wp can't be used and the entire buffer must be copied
> +		 * even though some data might be duplicated.
> +		 */
> +		bytes = priv->size;
> +	} else {
> +		src.cur =  priv->prev_wp - priv->start;
> +		bytes = wp - priv->prev_wp;
> +		priv->prev_wp = wp;
> +	}

Consider the following trace sessions:

  session 1 writes 60 bytes, no wrap, WP = 60        buffer: [0,60) = S1
  session 2 writes 70 bytes: [60,100), wraps, [0,30) WP = 30, wrap set
                                                     buffer: [0,30)  = S2 (end of it)
                                                             [30,60) = S1 (stale)
                                                             [60,100)= S2 (start of it)

The wrap path copies the whole buffer starting at WP, so the AUX buffer gets
30 stale bytes of S1 followed by all 70 bytes of S2. Nothing from S2 is lost,
but the output contains data that does not belong to the session.

Could we reset WP to the start of the buffer after every copy ?
The non-wrap case then always copies [start, wp), and a wrap can only
happen when one session produces more data than the buffer holds.
prev_wp then becomes unnecessary, as does the "wp < priv->prev_wp" check.

Does something like below make sense?

--- a/drivers/hwtracing/gtrace/rvtrace-ramsink.c
+++ b/drivers/hwtracing/gtrace/rvtrace-ramsink.c
@@ rvtrace_ramsink_copyto_auxbuf()
-	if (wp < priv->start || wp >= priv->end ||
-	    (!wrap && wp < priv->prev_wp))
+	if (wp < priv->start || wp >= priv->end)
 		return 0;
 
 	if (wrap) {
-		gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
-				  RVTRACE_RAMSINK_WPHIGH_OFF);
 		src.cur = wp - priv->start;
-		priv->prev_wp = priv->start;
 		/*
 		 * There is no way to tell if trRamWp wrapped around more than once.
 		 * The entire buffer must be copied even though some data might be duplicated.
 		 */
 		bytes = priv->size;
 	} else {
-		src.cur =  priv->prev_wp - priv->start;
-		bytes = wp - priv->prev_wp;
-		priv->prev_wp = wp;
+		src.cur = 0;
+		bytes = wp - priv->start;
 	}
 
 	/* Keep the latest trace when the destination aux buffer cant hold all the data */
@@
 	tbuf_to_pbuf_copy(&src, &dst, bytes);
+
+	/* Next session starts at the beginning of the buffer */
+	gtrace_write_pair(comp->pdata, priv->start, RVTRACE_RAMSINK_WPLOW_OFF,
+			  RVTRACE_RAMSINK_WPHIGH_OFF);
+
 	dev_dbg(&comp->dev, "Copied %zu bytes\n", bytes);
 	return bytes;
 }

Best regards,
Leo

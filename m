Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486462;
	b=g17OwcHaG8mTdDmH7ok4EaunTP+CzDblIGa+w5P8NoIFu6J6eIRgyoYdiXts1SlQI9Al
	 lQQCWzG7GYjhfLRK8rSfACthjfrZZFfqoFjA7K3IEgSESwLL3h/DKY6rfL8sWkkFxQicj
	 5d8mYxRmNi2lXuPC400Sho1H/LOhUwYL5z0fc3YPo0U3IHRrJiSvJl+OQyUkVHEStrAWj
	 ftR+ojg3cvRnNFrl86W5gPCh+xAFfwQtH/PWdGrYoK1kZJ8tck10SaXgnzqc7Fi+9wxUl
	 GskHS5SXLH7Ydy4HpboclF0Qtp0OPd63/7Jlj/d3uKA+BozR2f40eePH+3zeX+YPKbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
	b=LlCRp5O0rsF3StPxUiydXXrJ8NV5mlW2AG9qjQy25DATTNLIyD9zXjpUqRU7nlYtdQT7
	 FgE43gGgG/6ukSCv+JB2o9I/jePPlxpPXfzKJ0AMQaqkocPuapQyM8EdYMD0f6hAc2mDE
	 YTKxy9hRfPeA124CkCNUyiFON4/mbqOXKjXtzUM+Tsi61nk0P1cqgsShHt2E2t56jttox
	 stgyShZkUMaYjDBiqpiKYyLZSStvl+PrrN9fE5lHY/kTWkKdNWEijQl3Gaei7qyXweQjx
	 NKCRmb8IYA+zUtSgBFj5j5Zl/YfQUeSmOo7IZVWqnCniHXsFhh47ZZTJ3JA0wJ7sC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BCA606A690
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BCA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TL0kfXHB
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so340354eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486460; x=1798091260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=TL0kfXHBl+2Vbg+EXGhVAg3Su/DPwPjm1Llda6DfTpULCRxGfpqcWYjMF6TwmYTj2q
         IOmmP+33j1xltbj/b9kSfh+sloUrWvaRQb4WFC7wafOVWeotBphNT39bAmOL+fuZJjuf
         qhy9j/vSaXGma+63VegWceIqK+VSpRwcqqQIoh7xt0B1nGWFa5fDyYAl8SWM4yFly4fy
         K/adlZupS2ntNDCq2IWBsPwTzeleonIEk+AtVv58gxjAJmA6Ds6QIJb3Sz+GNQ/4ME69
         N8KsSLQQ8go2fZ3qbMhAwv3MqbAmxenSZOPjhh1TDH1uz4Btecv5Nj4dIxQARgnN04Is
         Esdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486460; x=1798091260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=ec/v3rGUfU0b4vOg/AyTttMRnjSdzyMoqV5A2ZdIa6iHfqGMJ685/vfPc8XTp1eckv
         KWx6zr/XhV9Ogr/VZKYztl44K6IcsC9bBCUuWROj86HJNH5qBziyuvKolsWLBCIFVm/T
         KLhhZVHqN+lPr/U3AKgbcjouRMsmItaAvFPK2u0n9CM+VgcVNG0PNFg5oSYsH2zvWGEq
         E2wDa0l0U/WQssvO5n6apyjSaPv3DwVr91RBDcDrcOm6PIgLFCFMYVrPvVuJ9p3oDhQB
         RcP+JDjfKbZpij4xGeJfEr5ORiQkQwuT6opq7kcfZWMbdwqFaPH8dsbDjTEptYoRDgtf
         QTrg==
X-Gm-Message-State: AB4q+uHc6UVVkFEpjN29Bp4pZEwTVInMD5G5ZwRZtGyR7uDIyZRVVHM/
	+x6z1X3MKceHFfxkQrvSLZJjYvP/WYayjvHIhaZV14kwtnnPVKyipmrFxKA/wMqWIE/zpSltWI5
	HQH5L3kRl6fk0YqRVrtDqt/29xQEPyDnSrIdgoUwMgwIxgMAM2FiYxLB7iNB7yHoBxuL3NAEa5h
	5b2uiPRM/oMFjJktfMXRkHfww8gJri2HSUAzeMIsG5SClIJrzI4Q==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.299.g237ac43ce3-goog


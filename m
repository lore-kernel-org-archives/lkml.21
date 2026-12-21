Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893145;
	b=RerJdhJ93ZxdcziiT9hGk2IVKQw/8wa20ERS4o/TzrWfTgwgreyJekMM7ZFTu75O+Afw
	 3DYQ8uaCk+UXscGSosTDo8Ft6CskfDElUjC9EcamaFObUrZbDMqVurGVlpVZE0pjDPvs5
	 sH0BesZRHwuolNkC5sXDc4llRR83ZD9PSEqviVzaZUJq+KSR55EdyCcdvi8FCniCms3CO
	 aRNc2H2JAQjZ6nyvv/AasCXTK1g+ym6YVdl7l43hEyks13ZXAXRuyCMdCG/7v2Rh71agC
	 f08+4IKzsESRgtgDyvU3UlgUgOD4GM9RYQTv7h9G0jHasN8AuyhJnBfO8x2C62TdMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bQw+TZricGGw24CZUENTZwjccysJbbRXwoAGYuXhLE8=;
	b=H30AzSP21FHbe/PEK2euOe0KkFkWKGRNNVhKKcngWm66AuPoU4LPcBC5mqJdn5oCYLoe
	 DsVCxyosNT8kKhFScRAIUpgegS/xvZRSqvdtj35zHQh3oFxhLZcjGsLv0gs4UmpVmFjSG
	 0cGk505z+jpsUkY3SZ6vz0e4lQ5601p1fyZX0NeEgMydhW2mc5LYLY5xVGkuLid56Zwq3
	 a/tJ09rhzo2QQTx/wM13Xlc4m1nDF4+f6fF0q5oq22y2kZgvhwyk1l3pcCiZDmGL8gfIt
	 TQt8+7BQxr2w6zjLEyFE5hYDvSESzvxl7pADovdIPrbpBuGRsLRPng7ohHkgc3RdQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZL3I2Z8;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C52606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C52606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZL3I2Z8
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so347225eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893143; x=1798497943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bQw+TZricGGw24CZUENTZwjccysJbbRXwoAGYuXhLE8=;
        b=bZL3I2Z81vXbcZ4ol0dJ4hXTlWXdQNMr7DN4jTzrziBrMijPBibNlT1A402/Max5uQ
         jcsRwjnADPfODwHDQHnJJgh9KgcTJF20F9NgJkwHy1hTx0rOW5xf9fkuFFO3ihaytwhN
         UT+p0vJgAJS/bKG+dIysniBWwa6+ME/bPgHm2qiqSCdgr0oJixSKczoB6WqRIAoX31ew
         qfM3qmbc+ZQMC9o+oeqdzclVhy95uWhrv8czFPuz6RZ4OoI4tA6WyP0AjdGmxWVK8TMi
         JWyP0b1KbpFEcdBazQklQWgoStEHt5v4BMHU32xElyAEWKE4jArk3oY5KUA9ZEVc6yG6
         6qbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893143; x=1798497943;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQw+TZricGGw24CZUENTZwjccysJbbRXwoAGYuXhLE8=;
        b=ZCcaQZay6V3I8Offd2Ob3AjwQqFnJqtHIXROV6HA7Rr4//bBMtAotsJF3RVjntD23b
         ebER506G2knJpjyOQ8kWjFnGqsviP3UC2QhqVoT1wOKwAF0bXpI2ov2z45OTIfdaNpNb
         3Kf5HjeTUBZEw0f8VXXD+NBLIaacNJTG50UAqroTNRZf72NGWji974XOyO0Y1VPOwQFa
         2ZvfC6B8cIA71ZV1i7rNWKWl2A10SpfcuID3rxjJCcVs0C9BdzcN/ORG0KBfTf1C1WmA
         pkmyz6+0Z00nd/opvH+tc3tQAdImEMl+ikZxQL8s1RlAoNWpTADDtXfwgzPb40SZ9j61
         IY1A==
X-Forwarded-Encrypted: i=1; AL+hErGfKuhAkmVVRSF0wS9SWE8WdM8Fp57aSUOrD9n2kBNOFN2yUIotmSW9l/MYkbQjiP122DEP2BKoqI6xb3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq+cdoqYlBgxXXlzrUIcRC8Mw78yW8SCNwe/8ouobVFfBSlaSL
	27bK1N3xZvyeJZsHejO6E2+fCbVKGqBi8QSJvDP5sbQyx+Sux9r5341H
X-Gm-Gg: AZFdTZdYkYBzjCo6sH+OZvPts4YGHZql4TupKmZ4Spa8z6EYwXepPFqq9w8QYfZ8XMu
	TGAyPwwrSotZZthzSurbVrqyNsFleAT5rICMMXa2r02HerEDD078PfzWeQ8UqI7ml4DmOc2Nxt1
	XrSAuW8AKRBCIVfC2NPyH7b28kp88TmZJ3zxGWj3r2JM5LCeiH+/tmi7i10akwbVaaSkHoZ4K04
	uTEfYhejuE6POnehWEfLOP+738D1P1oEebYQZBfnbPD7T/rCQt6DrmujuTmhF0Cdi1Wr4AJRMW/
	A7l3yeWNXTijltDvXV1ZKXQEx2Hdt+Ki3b5N9ICsRsJC9Z+X4ZbpmBoELqO1oI0i+jlS0L6vEID
	o6QGEaMJ4PbjA5Dul70uy3kYEvCtpRnUVSSuw3boku9dgZwBcOEPbw2CqT6+iMoV6kFIJKvEFMs
	AIZ07cpRu4lz5NxZrJdm8VkIfVwYycR7M+MjH1nm2fPa3Itn8eDtL5GJgfes4NYtaFPIdEijNpD
	F5zezPwqtxKSGPSZNAeGaXpmWFMJnCDGrCIwiwqLVRdCP5+ZPxpvTqFXZms2DNniyynE//RRUwj
	W6l8O+UYlcDM4bG0AHwSXCpDaZCStHYTr/EjOvDNcfb1+R8j44EppaO6qSl4mEWY1M5yb2dA
X-Received: by 2002:a05:7300:6d21:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38b27881b72mr7340eec.16.1797893142647;
        Mon, 21 Dec 2026 14:45:42 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29789595eec.12.2026.12.21.14.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:45:42 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: danielmaraboo@gmail.com,
	corbet@lwn.net
Cc: rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH v2 2/3] docs: translations: pt_BR: use sentence case in headings
Date: Mon, 21 Dec 2026 19:45:20 -0300
Message-ID: <d231c0841d2b4370daede1d75b67c7d5e60aebce.1797880598.git.lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797880598.git.lucasadramalho@gmail.com>
References: <cover.1797880598.git.lucasadramalho@gmail.com>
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

Use sentence case consistently in Brazilian Portuguese headings.
Keep proper names and acronyms capitalized and update references
to the renamed sections in the system call guide.

Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
---
 .../pt_BR/admin-guide/LSM/index.rst           |  2 +-
 Documentation/translations/pt_BR/index.rst    |  2 +-
 .../translations/pt_BR/process/2.Process.rst  |  6 ++--
 .../translations/pt_BR/process/4.Coding.rst   |  8 ++---
 .../pt_BR/process/adding-syscalls.rst         | 36 +++++++++----------
 .../pt_BR/process/applying-patches.rst        |  4 +--
 .../pt_BR/process/backporting.rst             |  2 +-
 .../pt_BR/process/botching-up-ioctls.rst      |  8 ++---
 .../translations/pt_BR/process/changes.rst    | 10 +++---
 .../code-of-conduct-interpretation.rst        |  4 +--
 .../pt_BR/process/code-of-conduct.rst         |  6 ++--
 .../pt_BR/process/coding-assistants.rst       |  4 +--
 .../process/contribution-maturity-model.rst   |  2 +-
 .../pt_BR/process/debugging/index.rst         |  2 +-
 .../translations/pt_BR/process/deprecated.rst |  2 +-
 .../pt_BR/process/development-process.rst     |  2 +-
 .../pt_BR/process/email-clients.rst           |  2 +-
 .../process/embargoed-hardware-issues.rst     |  2 +-
 .../translations/pt_BR/process/howto.rst      |  6 ++--
 .../pt_BR/process/kernel-docs.rst             |  6 ++--
 .../pt_BR/process/kernel-driver-statement.rst |  4 +--
 .../process/kernel-enforcement-statement.rst  |  2 +-
 .../pt_BR/process/license-rules.rst           |  2 +-
 .../pt_BR/process/maintainer-kvm-x86.rst      | 16 ++++-----
 .../pt_BR/process/maintainer-netdev.rst       |  6 ++--
 .../process/maintainer-soc-clean-dts.rst      |  6 ++--
 .../pt_BR/process/maintainer-soc.rst          | 18 +++++-----
 .../pt_BR/process/submitting-patches.rst      |  6 ++--
 28 files changed, 88 insertions(+), 88 deletions(-)

diff --git a/Documentation/translations/pt_BR/admin-guide/LSM/index.rst b/Documentation/translations/pt_BR/admin-guide/LSM/index.rst
index 353ed472f..f167bcb38 100644
--- a/Documentation/translations/pt_BR/admin-guide/LSM/index.rst
+++ b/Documentation/translations/pt_BR/admin-guide/LSM/index.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 ===========================================
-Uso dos Módulos de Segurança do Linux (LSM)
+Uso dos módulos de segurança do Linux (LSM)
 ===========================================
 
 O framework dos Módulos de Segurança do Linux (LSM - Linux Security Module)
diff --git a/Documentation/translations/pt_BR/index.rst b/Documentation/translations/pt_BR/index.rst
index c33a6f695..ad31dcb77 100644
--- a/Documentation/translations/pt_BR/index.rst
+++ b/Documentation/translations/pt_BR/index.rst
@@ -3,7 +3,7 @@
 
 
 =========================================
-Documentação do Kernel Linux em Português
+Documentação do kernel Linux em português
 =========================================
 
 .. raw:: latex
diff --git a/Documentation/translations/pt_BR/process/2.Process.rst b/Documentation/translations/pt_BR/process/2.Process.rst
index 1e0e7dd6e..9d58ce1be 100644
--- a/Documentation/translations/pt_BR/process/2.Process.rst
+++ b/Documentation/translations/pt_BR/process/2.Process.rst
@@ -14,7 +14,7 @@ para manter o desenvolvimento acontecendo de forma fluida. Uma
 compreensão sólida de como o processo funciona é necessária para ser uma
 parte eficaz dele.
 
-A Visão Geral
+A visão geral
 -------------
 
 O kernel Linux usa um modelo de desenvolvimento de lançamento contínuo
@@ -144,7 +144,7 @@ Não há planos conhecidos para suporte de longo prazo para nenhum lançamento
 futuro específico.
 
 
-O Ciclo de Vida de um Patch
+O ciclo de vida de um patch
 ---------------------------
 
 Os patches não vão diretamente do teclado do desenvolvedor para o kernel
@@ -217,7 +217,7 @@ empregadores) é tentar reduzir todo o processo a uma única etapa de
 "integração no mainline". Essa abordagem invariavelmente leva à frustração
 de todos os envolvidos.
 
-Como os patches entram no Kernel
+Como os patches entram no kernel
 --------------------------------
 
 Existe exatamente uma pessoa que pode integrar patches no repositório do
diff --git a/Documentation/translations/pt_BR/process/4.Coding.rst b/Documentation/translations/pt_BR/process/4.Coding.rst
index 9c40f5468..1ae31f241 100644
--- a/Documentation/translations/pt_BR/process/4.Coding.rst
+++ b/Documentation/translations/pt_BR/process/4.Coding.rst
@@ -20,7 +20,7 @@ ajudar nessa busca.
 Armadilhas
 ----------
 
-Estilo de Codificação
+Estilo de codificação
 *********************
 
 O kernel há muito possui um estilo de codificação padrão, descrito em
@@ -76,7 +76,7 @@ serão definidas automaticamente se você estiver usando um editor compatível
 com o EditorConfig. Consulte o site oficial do EditorConfig para obter mais
 informações: https://editorconfig.org/
 
-Camadas de Abstração
+Camadas de abstração
 ********************
 
 Os professores de Ciência da Computação ensinam os alunos a fazerem uso
@@ -140,7 +140,7 @@ múltiplas vezes e permitem que o compilador realize a checagem de tipos nos
 argumentos e no valor de retorno.
 
 
-Funções Inline
+Funções inline
 **************
 
 No entanto, as funções inline apresentam um perigo próprio. Os programadores
@@ -166,7 +166,7 @@ liberal da palavra-chave "inline" pode não apenas ser excessiva; ela também po
 ser irrelevante.
 
 
-Mecanismo de Trava
+Mecanismo de trava
 ******************
 
 Em maio de 2006, a pilha de rede "Devicescape" foi, com grande alarde, lançada
diff --git a/Documentation/translations/pt_BR/process/adding-syscalls.rst b/Documentation/translations/pt_BR/process/adding-syscalls.rst
index 99607ee5f..de66b599b 100644
--- a/Documentation/translations/pt_BR/process/adding-syscalls.rst
+++ b/Documentation/translations/pt_BR/process/adding-syscalls.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 =======================================
-Adicionando uma Nova Chamada de Sistema
+Adicionando uma nova chamada de sistema
 =======================================
 
 Este documento descreve o que está envolvido na adição de uma nova chamada de
@@ -10,7 +10,7 @@ submissão em
 :ref:`Documentation/translations/pt_BR/process/submitting-patches.rst <pt_BR_submittingpatches>`.
 
 
-Alternativas às Chamadas de Sistema
+Alternativas às chamadas de sistema
 -----------------------------------
 
 A primeira coisa a se considerar ao adicionar uma nova chamada de sistema é se
@@ -57,7 +57,7 @@ melhor se adapta à sua interface.
    relacionada a um processo.
 
 
-Projetando a API: Planejando a Extensibilidade
+Projetando a API: planejando a extensibilidade
 ----------------------------------------------
 
 Uma nova chamada de sistema faz parte da API do kernel e deve ser suportada
@@ -113,7 +113,7 @@ Veja :manpage:`perf_event_open(2)` e a função ``perf_copy_attr()`` (em
 ``kernel/events/core.c``) para um exemplo desta abordagem.
 
 
-Projetando a API: Outras Considerações
+Projetando a API: outras considerações
 --------------------------------------
 
 Se a sua nova chamada de sistema permitir que o espaço do usuário se refira a
@@ -208,7 +208,7 @@ Novas propostas de chamadas de sistema, como qualquer alteração na API do
 kernel, devem sempre ser enviadas com cópia (cc'ed) para linux-api@vger.kernel.org.
 
 
-Implementação Genérica de Chamadas de Sistema
+Implementação genérica de chamadas de sistema
 ---------------------------------------------
 
 O ponto de entrada principal para a sua nova chamada de sistema xyzzy(2) será chamado
@@ -311,7 +311,7 @@ Para resumir, você precisa de um commit que inclua:
  - Stub de fallback em ``kernel/sys_ni.c``
 
 
-Implementação de Chamadas de Sistema em x86
+Implementação de chamadas de sistema em x86
 -------------------------------------------
 
 Para interligar (wire up) a sua nova chamada de sistema nas plataformas x86, você
@@ -329,7 +329,7 @@ e uma entrada "i386" em ``arch/x86/entry/syscalls/syscall_32.tbl``::
 Novamente, esses números estão sujeitos a alterações caso ocorram conflitos na
 janela de mesclagem (merge window) relevante.
 
-Chamadas de Sistema de Compatibilidade (Genéricas)
+Chamadas de sistema de compatibilidade (genéricas)
 --------------------------------------------------
 
 Para a maioria das chamadas de sistema, a mesma implementação de 64 bits pode
@@ -424,10 +424,10 @@ Desde a versão 6.11
 ~~~~~~~~~~~~~~~~~~~
 
 Isso se aplica a todas as arquiteturas listadas em
-:ref:`Desde a versão 6.11<pt_BR_syscall_generic_6_11>` sob "Implementação Genérica de
-Chamadas de Sistema", exceto arm64. Veja
-:ref:`Chamadas de Sistema de Compatibilidade (arm64)<pt_BR_compat_arm64>` para mais
-informações.
+:ref:`Desde a versão 6.11<pt_BR_syscall_generic_6_11>` sob "Implementação
+genérica de chamadas de sistema", exceto arm64. Veja
+:ref:`Chamadas de sistema de compatibilidade (arm64)<pt_BR_compat_arm64>` para
+mais informações.
 
 Você precisa estender a entrada em ``scripts/syscall.tbl`` com uma coluna extra
 para indicar que um programa de espaço do usuário de 32 bits rodando em um
@@ -446,7 +446,7 @@ Para resumir, você precisa de:
 
 .. _pt_BR_compat_arm64:
 
-Chamadas de Sistema de Compatibilidade (arm64)
+Chamadas de sistema de compatibilidade (arm64)
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
 No arm64, existe uma tabela de syscall dedicada para chamadas de sistema de
@@ -457,7 +457,7 @@ a esta tabela especificando o ponto de entrada compat::
     468   common     xyzzy     sys_xyzzy    compat_sys_xyzzy
 
 
-Chamadas de Sistema de Compatibilidade (x86)
+Chamadas de sistema de compatibilidade (x86)
 --------------------------------------------
 
 Para interligar a arquitetura x86 de uma chamada de sistema com uma versão de
@@ -492,7 +492,7 @@ dos seus argumentos de fato se mapeiam exatamente do x32 (-mx32) para os seus
 equivalentes de 32 bits (-m32) ou 64 bits (-m64).
 
 
-Chamadas de Sistema com Retorno para Outro Local
+Chamadas de sistema com retorno para outro local
 ------------------------------------------------
 
 Para a maioria das chamadas de sistema (syscalls), assim que a execução é
@@ -544,7 +544,7 @@ isso é tão simples quanto adicionar um #define em
     #define stub_xyzzy sys_xyzzy
 
 
-Outros Detalhes
+Outros detalhes
 ---------------
 
 A maior parte do kernel trata as chamadas de sistema de maneira genérica, mas
@@ -590,7 +590,7 @@ xfstests para alterações relacionadas a sistemas de arquivos.
  - git://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git
 
 
-Página de Manual (Man Page)
+Página de manual (man page)
 ---------------------------
 
 Todas as novas chamadas de sistema devem vir acompanhadas de uma página de
@@ -604,7 +604,7 @@ linux-man@vger.kernel.org. Para mais detalhes, consulte
 https://www.kernel.org/doc/man-pages/patches.html
 
 
-Não invoque Chamadas de Sistema dentro do Kernel
+Não invoque chamadas de sistema dentro do kernel
 ------------------------------------------------
 
 As chamadas de sistema são, como mencionado acima, pontos de interação entre o
@@ -637,7 +637,7 @@ Exceções a essa regra são permitidas apenas em substituições (overrides)
 específicas de cada arquitetura, wrappers de compatibilidade específicos de cada
 arquitetura ou outros códigos dentro do diretório arch/.
 
-Referências e Fontes
+Referências e fontes
 --------------------
 
  - Artigo da LWN por Michael Kerrisk sobre o uso do argumento flags em chamadas
diff --git a/Documentation/translations/pt_BR/process/applying-patches.rst b/Documentation/translations/pt_BR/process/applying-patches.rst
index 143603b99..0c9154141 100644
--- a/Documentation/translations/pt_BR/process/applying-patches.rst
+++ b/Documentation/translations/pt_BR/process/applying-patches.rst
@@ -2,7 +2,7 @@
 
 .. _pt_BR_applying_patches:
 
-Aplicando Patches ao Kernel Linux
+Aplicando patches ao kernel Linux
 +++++++++++++++++++++++++++++++++
 
 Autor Original:
@@ -23,7 +23,7 @@ diferentes árvores do kernel (e exemplos de como aplicar seus patches
 específicos) também é fornecida.
 
 
-O que é um Patch?
+O que é um patch?
 =================
 
 Um patch é um pequeno documento de texto que contém uma diferença (delta) de
diff --git a/Documentation/translations/pt_BR/process/backporting.rst b/Documentation/translations/pt_BR/process/backporting.rst
index 85128c1ee..ce39b4c89 100644
--- a/Documentation/translations/pt_BR/process/backporting.rst
+++ b/Documentation/translations/pt_BR/process/backporting.rst
@@ -503,7 +503,7 @@ uma inspeção manual.
 Claro, esta é apenas uma inspeção visual; o teste real é compilar e executar o
 kernel (ou programa) com o patch aplicado.
 
-Testes de compilação (Build testing)
+Testes de compilação (build testing)
 ------------------------------------
 
 Não abordaremos os testes em tempo de execução aqui, mas pode ser uma boa ideia
diff --git a/Documentation/translations/pt_BR/process/botching-up-ioctls.rst b/Documentation/translations/pt_BR/process/botching-up-ioctls.rst
index 193297619..095596c26 100644
--- a/Documentation/translations/pt_BR/process/botching-up-ioctls.rst
+++ b/Documentation/translations/pt_BR/process/botching-up-ioctls.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 ============================================
-(Como evitar) Deixar as ioctls malfeitas
+(Como evitar) deixar as ioctls malfeitas
 ============================================
 
 De: https://blog.ffwll.ch/2013/11/botching-up-ioctls.html
@@ -91,7 +91,7 @@ pelo menos, uma extensão para qualquer interface fornecida.
  * Tenha casos de teste simples para tudo o que foi mencionado acima.
 
 
-Diversão com caminhos de erro (Error Paths)
+Diversão com caminhos de erro (error paths)
 -------------------------------------------
 
 Hoje em dia, não temos mais nenhuma desculpa para que os drivers drm sejam pequenos
@@ -141,7 +141,7 @@ de qualquer maneira:
    código de hangcheck e os processos que estão aguardando (waiters).
 
 
-Tempo, Espera e a Perda de Prazos
+Tempo, espera e a perda de prazos
 ---------------------------------
 
 As GPUs fazem quase tudo de forma assíncrona, portanto, temos a necessidade de
@@ -191,7 +191,7 @@ aprender aqui.
    necessidades.
 
 
-Evitando o vazamento de recursos (Leaking Resources, Not)
+Evitando o vazamento de recursos (leaking resources, not)
 ---------------------------------------------------------
 
 Um driver drm completo essencialmente implementa um pequeno SO, mas especializado
diff --git a/Documentation/translations/pt_BR/process/changes.rst b/Documentation/translations/pt_BR/process/changes.rst
index 3359e5ecd..439c2b07f 100644
--- a/Documentation/translations/pt_BR/process/changes.rst
+++ b/Documentation/translations/pt_BR/process/changes.rst
@@ -2,7 +2,7 @@
 
 
 
-Requisitos mínimos para compilar o Kernel
+Requisitos mínimos para compilar o kernel
 ++++++++++++++++++++++++++++++++++++++++++
 
 Introdução
@@ -15,7 +15,7 @@ Este documento é originalmente baseado no meu arquivo 'Changes' para os kernels
 2.0.x e portanto, deve créditos às mesmas pessoas que aquele arquivo (Jared
 Mauch, Axel Boldt, Alessandro Sigala e inúmeros outros usuários em toda a rede).
 
-Requisitos Mínimos Atuais
+Requisitos mínimos atuais
 ****************************
 
 Atualize para pelo **menos** estas revisões de software antes de pensar que
@@ -70,7 +70,7 @@ xfsprogs               2.6.0            xfs_db -V
 
 .. [#f1] O Sphinx é necessário apenas para gerar a documentação do Kernel.
 
-Compilação do Kernel
+Compilação do kernel
 *********************
 
 GCC
@@ -338,7 +338,7 @@ Mudanças gerais
 Caso você tenha necessidades avançadas de configuração de rede, você deve
 provavelmente considerar o uso das ferramentas de rede do iproute2.
 
-Filtro de Pacotes / NAT
+Filtro de pacotes / NAT
 ------------------------
 
 O código de filtragem de pacotes e NAT utiliza as mesmas ferramentas da série
@@ -394,7 +394,7 @@ eventos de machine check quando opção CONFIG_X86_MCE está ativada. Eventos de
 machine check são erros relatados pela CPU. O processamento desses eventos é
 fortemente recomendado.
 
-Documentação do Kernel
+Documentação do kernel
 ***********************
 
 Sphinx
diff --git a/Documentation/translations/pt_BR/process/code-of-conduct-interpretation.rst b/Documentation/translations/pt_BR/process/code-of-conduct-interpretation.rst
index c40886e3d..769fc639e 100644
--- a/Documentation/translations/pt_BR/process/code-of-conduct-interpretation.rst
+++ b/Documentation/translations/pt_BR/process/code-of-conduct-interpretation.rst
@@ -2,7 +2,7 @@
 
 .. _pt_BR_code_of_conduct_interpretation:
 
-Interpretação do Código de Conduta do Kernel Linux
+Interpretação do Código de Conduta do kernel Linux
 ==================================================
 
 O :ref:`pt_BR_code_of_conduct` é um documento geral que tem como objetivo
@@ -166,7 +166,7 @@ Como a maneira pela qual interpretamos e aplicamos o Código de Conduta
 evoluirá com o tempo, este documento será atualizado quando necessário para
 refletir quaisquer mudanças.
 
-Aplicação para Violações de Comportamento Inaceitável do Código de Conduta
+Aplicação para violações de comportamento inaceitável do Código de Conduta
 ----------------------------------------------------------------------------
 
 O comitê do Código de Conduta trabalha para garantir que nossa comunidade
diff --git a/Documentation/translations/pt_BR/process/code-of-conduct.rst b/Documentation/translations/pt_BR/process/code-of-conduct.rst
index 8a3da70b7..e995edf13 100644
--- a/Documentation/translations/pt_BR/process/code-of-conduct.rst
+++ b/Documentation/translations/pt_BR/process/code-of-conduct.rst
@@ -5,7 +5,7 @@
 Código de Conduta de Compromisso do Colaborador
 +++++++++++++++++++++++++++++++++++++++++++++++
 
-Nosso Compromisso
+Nosso compromisso
 =================
 
 No interesse de promover um ambiente aberto e acolhedor, nós, como colaboradores
@@ -16,7 +16,7 @@ identidade e expressão de gênero, nível de experiência, educação, status
 socioeconômico, nacionalidade, aparência pessoal, raça, religião ou identidade
 e orientação sexual.
 
-Nossos Padrões
+Nossos padrões
 ==============
 
 Exemplos de comportamentos que contribuem para a criação de um ambiente positivo
@@ -40,7 +40,7 @@ Exemplos de comportamentos inaceitáveis por parte dos participantes incluem:
 * Qualquer outra conduta que possa ser razoavelmente considerada inadequada em um
   ambiente profissional
 
-Nossas Responsabilidades
+Nossas responsabilidades
 ========================
 
 Os mantenedores são responsáveis por esclarecer os padrões de comportamento
diff --git a/Documentation/translations/pt_BR/process/coding-assistants.rst b/Documentation/translations/pt_BR/process/coding-assistants.rst
index 906dc880e..52374e169 100644
--- a/Documentation/translations/pt_BR/process/coding-assistants.rst
+++ b/Documentation/translations/pt_BR/process/coding-assistants.rst
@@ -1,6 +1,6 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-IA Assistente de código
+IA assistente de código
 +++++++++++++++++++++++
 
 Esta documentação fornece um guia para ferramentas de IA e desenvolvedores que
@@ -17,7 +17,7 @@ Para diretrizes sobre conteúdo gerado por assistentes de IA, veja:
 
 * Documentation/process/generated-content.rst
 
-Licenças e Requisitos Legais
+Licenças e requisitos legais
 ============================
 
 Todas as contribuições devem estar de acordo com os requisitos de licença do
diff --git a/Documentation/translations/pt_BR/process/contribution-maturity-model.rst b/Documentation/translations/pt_BR/process/contribution-maturity-model.rst
index bb003c4cd..ff9a01590 100644
--- a/Documentation/translations/pt_BR/process/contribution-maturity-model.rst
+++ b/Documentation/translations/pt_BR/process/contribution-maturity-model.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 =======================================================
-Modelos de Maturidade para Contribuição no Kernel Linux
+Modelos de maturidade para contribuição no kernel Linux
 =======================================================
 
 
diff --git a/Documentation/translations/pt_BR/process/debugging/index.rst b/Documentation/translations/pt_BR/process/debugging/index.rst
index 89a7770b1..13f072ff6 100644
--- a/Documentation/translations/pt_BR/process/debugging/index.rst
+++ b/Documentation/translations/pt_BR/process/debugging/index.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 =======================================================
-Dicas de depuração para desenvolvedores do Kernel Linux
+Dicas de depuração para desenvolvedores do kernel Linux
 =======================================================
 
 Guias gerais
diff --git a/Documentation/translations/pt_BR/process/deprecated.rst b/Documentation/translations/pt_BR/process/deprecated.rst
index 2793a1fc9..3c9cfe358 100644
--- a/Documentation/translations/pt_BR/process/deprecated.rst
+++ b/Documentation/translations/pt_BR/process/deprecated.rst
@@ -195,7 +195,7 @@ problemas, é possível inicializar o sistema temporariamente com a opção de
 depuração "`no_hash_pointers
 <https://git.kernel.org/linus/5ead723a20e0447bc7db33dc3070b420e5f80aa6>`_".
 
-Matrizes de Tamanho Variável (VLAs)
+Matrizes de tamanho variável (VLAs)
 -----------------------------------
 O uso de VLAs (Variable Length Arrays) na pilha de execução gera um código de
 máquina muito pior do que matrizes de tamanho estático na pilha. Embora esses
diff --git a/Documentation/translations/pt_BR/process/development-process.rst b/Documentation/translations/pt_BR/process/development-process.rst
index e1441cec8..f90678353 100644
--- a/Documentation/translations/pt_BR/process/development-process.rst
+++ b/Documentation/translations/pt_BR/process/development-process.rst
@@ -2,7 +2,7 @@
 
 .. _pt_BR_development_process_main:
 
-Guia para o Processo de Desenvolvimento do Kernel
+Guia para o processo de desenvolvimento do kernel
 =================================================
 
 O objetivo deste documento é ajudar desenvolvedores (e seus gerentes)
diff --git a/Documentation/translations/pt_BR/process/email-clients.rst b/Documentation/translations/pt_BR/process/email-clients.rst
index 962d8d7a0..42b47c737 100644
--- a/Documentation/translations/pt_BR/process/email-clients.rst
+++ b/Documentation/translations/pt_BR/process/email-clients.rst
@@ -17,7 +17,7 @@ como texto bruto, incluindo todos os cabeçalhos. Execute ``git am raw_email.txt
 e então revise o changelog com ``git log``. Quando isso funcionar, envie o
 patch para a(s) lista(s) de discussão apropriada(s).
 
-Preferências Gerais
+Preferências gerais
 -------------------
 
 Os patches para o kernel Linux são enviados por email, preferencialmente como
diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
index 4fdae43d9..68ad1b9ea 100644
--- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
@@ -80,7 +80,7 @@ comunidade do kernel está ciente da natureza sensível de tais problemas e
 oferece um Memorando de Entendimento em vez disso.
 
 
-Memorando de Entendimento
+Memorando de entendimento
 -------------------------
 
 A comunidade do kernel Linux compreende profundamente a necessidade de manter
diff --git a/Documentation/translations/pt_BR/process/howto.rst b/Documentation/translations/pt_BR/process/howto.rst
index 712edc339..0e0662774 100644
--- a/Documentation/translations/pt_BR/process/howto.rst
+++ b/Documentation/translations/pt_BR/process/howto.rst
@@ -61,7 +61,7 @@ documentados; não espere que as pessoas se adaptem a você ou à forma de fazer
 as coisas da sua empresa.
 
 
-Questões Legais
+Questões legais
 ---------------
 
 O código-fonte do kernel Linux é lançado sob a GPL. Por favor, veja o arquivo
@@ -251,7 +251,7 @@ específicos. Esses diferentes branches são:
   - Árvores específicas de subsistemas
   - Árvore de testes de integração linux-next
 
-Árvore principal (Mainline tree)
+Árvore principal (mainline tree)
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 A árvore principal é mantida por Linus Torvalds e pode ser encontrada em
@@ -357,7 +357,7 @@ window). Testadores aventureiros são muito bem-vindos para testar a
 linux-next em tempo de execução.
 
 
-Relato de Bugs
+Relato de bugs
 --------------
 
 O arquivo 'Documentation/admin-guide/reporting-issues.rst' no diretório
diff --git a/Documentation/translations/pt_BR/process/kernel-docs.rst b/Documentation/translations/pt_BR/process/kernel-docs.rst
index dd204430f..4f363247a 100644
--- a/Documentation/translations/pt_BR/process/kernel-docs.rst
+++ b/Documentation/translations/pt_BR/process/kernel-docs.rst
@@ -2,7 +2,7 @@
 
 .. _pt_BR_kernel_docs:
 
-Índice de Documentação Adicional do Kernel
+Índice de documentação adicional do kernel
 ==========================================
 
 A necessidade de um documento como este tornou-se evidente na lista de discussão
@@ -35,7 +35,7 @@ documento, o(s) "Autor(es)", a "URL" onde podem ser encontrados, algumas
    remover periodicamente recursos à medida que se tornem obsoletos ou
    desatualizados; com exceção de livros fundamentais.
 
-Documentação na árvore do Kernel
+Documentação na árvore do kernel
 --------------------------------
 
 Os manuais Sphinx devem ser compilados com ``make {htmldocs | pdfdocs | epubdocs}``.
@@ -75,7 +75,7 @@ Documentação on-line
         programação de módulos. Repleto de exemplos. Atualmente, a nova versão
         está sendo mantida ativamente em https://github.com/sysprog21/lkmpg.
 
-Livros Publicados
+Livros publicados
 -----------------
 
     * Título: **The Linux Memory Manager**
diff --git a/Documentation/translations/pt_BR/process/kernel-driver-statement.rst b/Documentation/translations/pt_BR/process/kernel-driver-statement.rst
index 5a8a8f41d..e4aa5979b 100644
--- a/Documentation/translations/pt_BR/process/kernel-driver-statement.rst
+++ b/Documentation/translations/pt_BR/process/kernel-driver-statement.rst
@@ -1,9 +1,9 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-Declaração sobre Drivers do Kernel
+Declaração sobre drivers do kernel
 ----------------------------------
 
-Posicionamento sobre os Módulos do Kernel Linux
+Posicionamento sobre os módulos do kernel Linux
 ===============================================
 
 
diff --git a/Documentation/translations/pt_BR/process/kernel-enforcement-statement.rst b/Documentation/translations/pt_BR/process/kernel-enforcement-statement.rst
index c2e7dd2f2..90e8eefee 100644
--- a/Documentation/translations/pt_BR/process/kernel-enforcement-statement.rst
+++ b/Documentation/translations/pt_BR/process/kernel-enforcement-statement.rst
@@ -1,6 +1,6 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-Declaração de Aplicação do Kernel Linux
+Declaração de aplicação do kernel Linux
 ---------------------------------------
 
 Como desenvolvedores do kernel Linux, temos um grande interesse em como nosso
diff --git a/Documentation/translations/pt_BR/process/license-rules.rst b/Documentation/translations/pt_BR/process/license-rules.rst
index 3cbc1dccb..9a5c12fc2 100644
--- a/Documentation/translations/pt_BR/process/license-rules.rst
+++ b/Documentation/translations/pt_BR/process/license-rules.rst
@@ -149,7 +149,7 @@ Sintaxe do identificador de licença
 
       // SPDX-License-Identifier: GPL-1.0+ AND LGPL-2.1+
 
-Identificadores de Licença
+Identificadores de licença
 --------------------------
 
 As licenças atualmente em uso, bem como as licenças para código adicionado ao
diff --git a/Documentation/translations/pt_BR/process/maintainer-kvm-x86.rst b/Documentation/translations/pt_BR/process/maintainer-kvm-x86.rst
index 60712b9e9..3f5a234e6 100644
--- a/Documentation/translations/pt_BR/process/maintainer-kvm-x86.rst
+++ b/Documentation/translations/pt_BR/process/maintainer-kvm-x86.rst
@@ -50,7 +50,7 @@ na ``next`` via um "Cthulhu merge" conforme a necessidade, ou seja, sempre que
 uma branch de tópico é atualizada. Como resultado, force pushes para a branch
 ``next`` são comuns.
 
-Ciclo de Vida
+Ciclo de vida
 ~~~~~~~~~~~~~
 As correções (fixes) destinadas ao lançamento atual, também conhecido como
 mainline, são normalmente aplicadas diretamente na árvore principal do KVM, ou
@@ -93,7 +93,7 @@ build ou falham em testes resultam em mantenedores infelizes!
 Desenvolvimento
 ---------------
 
-Árvore/Branch Base
+Árvore/branch base
 ~~~~~~~~~~~~~~~~~~
 Correções destinadas ao lançamento atual, também conhecido como mainline, devem
 ser baseadas em ``git://git.kernel.org/pub/scm/virt/kvm/kvm.git master``. Note
@@ -116,7 +116,7 @@ release candidate no qual a ``kvm-x86 next`` se baseia. Se você não tiver
 certeza se um patch/série é verdadeiramente multi-arquitetura, erre pelo lado da
 cautela e trate-o como tal, ou seja, use uma base comum.
 
-Estilo de Codificação
+Estilo de codificação
 ~~~~~~~~~~~~~~~~~~~~~
 Quando se trata de estilo, nomenclatura, padrões, etc., a consistência é a
 prioridade número um no KVM x86. Se tudo mais falhar, siga o que já existe.
@@ -262,7 +262,7 @@ o backport automático de tags Fixes: por padrão. Alguns patches selecionados
 automaticamente são portados, mas exigem aprovação explícita do mantenedor
 (pesquise por MANUALSEL).
 
-Referências a Funções
+Referências a funções
 ~~~~~~~~~~~~~~~~~~~~~
 Quando uma função for mencionada em um comentário, changelog ou shortlog (ou em
 qualquer outro lugar, aliás), use o formato ``nome_da_funcao()``. Os parênteses
@@ -301,7 +301,7 @@ Se você não puder testar totalmente uma mudança, por exemplo, devido à falta
 hardware, declare claramente qual nível de teste você foi capaz de realizar,
 por exemplo, na cover letter (carta de apresentação).
 
-Novos Recursos
+Novos recursos
 ~~~~~~~~~~~~~~
 Com uma exceção, novos recursos *devem* vir acompanhados de cobertura de testes.
 Testes específicos do KVM não são estritamente obrigatórios, por exemplo, se a
@@ -327,7 +327,7 @@ RFC, e a carta de apresentação (cover letter) deve declarar claramente que tip
 de feedback é solicitado/esperado. Não abuse do processo de RFC; as RFCs
 normalmente não receberão uma revisão profunda.
 
-Correções de Bugs
+Correções de bugs
 ~~~~~~~~~~~~~~~~~
 Exceto por bugs "óbvios" encontrados por inspeção, as correções devem vir
 acompanhadas de um reprodutor (reproducer) para o bug que está sendo corrigido.
@@ -368,7 +368,7 @@ letter) ou na seção que o git ignora. Forneça um Link: formal para relatório
 de bugs e/ou discussões que levaram ao patch. O contexto de por que uma mudança
 foi feita é altamente valioso para futuros leitores.
 
-Base do Git (Git Base)
+Base do Git (Git base)
 ~~~~~~~~~~~~~~~~~~~~~~
 Se você estiver usando o git versão 2.9.0 ou posterior (Googlers, isso inclui
 todos vocês!), use ``git format-patch`` com a flag ``--base`` para incluir
@@ -384,7 +384,7 @@ KVM x86 e alimentar isso no ``--base``. Por exemplo,
 extrair ``pmu`` do nome da branch atual para resultar em ``--base=x/pmu``, onde
 ``x`` é o nome que seu repositório usa para rastrear o remoto do KVM x86.
 
-Postagem Conjunta de Testes
+Postagem conjunta de testes
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~
 KVM selftests que estão associados a mudanças no KVM, por exemplo, testes de
 regressão para correções de bugs, devem ser postados junto com as mudanças do
diff --git a/Documentation/translations/pt_BR/process/maintainer-netdev.rst b/Documentation/translations/pt_BR/process/maintainer-netdev.rst
index 2f90bd93e..d9c072559 100644
--- a/Documentation/translations/pt_BR/process/maintainer-netdev.rst
+++ b/Documentation/translations/pt_BR/process/maintainer-netdev.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 =====================================
-Subsistema de Rede do Linux (netdev)
+Subsistema de rede do Linux (netdev)
 =====================================
 
 tl;dr
@@ -36,7 +36,7 @@ https://lore.kernel.org/netdev/.
 À exceção dos subsistemas mencionados anteriormente, todo o desenvolvimento de
 rede do Linux (ex: RFCs, revisões, comentários, etc.) ocorre na **netdev**.
 
-Ciclo de Desenvolvimento
+Ciclo de desenvolvimento
 ------------------------
 
 Aqui está um pouco de informação contextual sobre a cadência de desenvolvimento
@@ -464,7 +464,7 @@ uso direto de ``__free()`` dentro do núcleo de rede (networking core) e drivers
 é desencorajado. Orientações semelhantes se aplicam à declaração de variáveis
 no meio da função.
 
-Patches de limpeza (Clean-up patches)
+Patches de limpeza (clean-up patches)
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 A netdev desencoraja patches que realizam limpezas simples que não estejam no
diff --git a/Documentation/translations/pt_BR/process/maintainer-soc-clean-dts.rst b/Documentation/translations/pt_BR/process/maintainer-soc-clean-dts.rst
index 7256c7153..c227fab7a 100644
--- a/Documentation/translations/pt_BR/process/maintainer-soc-clean-dts.rst
+++ b/Documentation/translations/pt_BR/process/maintainer-soc-clean-dts.rst
@@ -1,10 +1,10 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 =====================================================
-Plataformas SoC com Requisitos de Conformidade de DTS
+Plataformas SoC com requisitos de conformidade de DTS
 =====================================================
 
-Visão Geral
+Visão geral
 -----------
 
 As plataformas SoC ou subarquiteturas devem seguir todas as regras de
@@ -12,7 +12,7 @@ Documentation/translations/pt_BR/process/maintainer-soc.rst. Este
 documento, referenciado em MAINTAINERS, impõe requisitos adicionais
 listados abaixo.
 
-Conformidade Estrita com DT Schema de DTS e dtc
+Conformidade estrita com DT Schema de DTS e dtc
 -----------------------------------------------
 
 Nenhuma alteração nos arquivos de origem do Devicetree da plataforma SoC
diff --git a/Documentation/translations/pt_BR/process/maintainer-soc.rst b/Documentation/translations/pt_BR/process/maintainer-soc.rst
index e98c8fcc1..a5ce71581 100644
--- a/Documentation/translations/pt_BR/process/maintainer-soc.rst
+++ b/Documentation/translations/pt_BR/process/maintainer-soc.rst
@@ -4,7 +4,7 @@
 Subsistema SoC
 ==============
 
-Visão Geral
+Visão geral
 -----------
 
 O subsistema SoC é um local de agregação para códigos específicos de SoC
@@ -54,7 +54,7 @@ O que a árvore SoC não é, contudo, é um local para alterações de código
 específicas da arquitetura. Cada arquitetura possui seus próprios mantenedores
 que são responsáveis pelos detalhes arquiteturais, erratas de CPU e afins.
 
-Submetendo Patches para um Determinado SoC
+Submetendo patches para um determinado SoC
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Todos os patches típicos relacionados à plataforma devem ser enviados por meio
@@ -65,7 +65,7 @@ defconfig compartilhada; portanto, ignore sua saída e crie manualmente a lista
 de CC baseada no arquivo ``MAINTAINERS`` ou use algo como
 ``scripts/get_maintainer.pl -f drivers/soc/FOO/``.
 
-Submetendo Patches para os Mantenedores Principais de SoC
+Submetendo patches para os mantenedores principais de SoC
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Os mantenedores principais de SoC podem ser contatados via o alias
@@ -90,7 +90,7 @@ Note que o endereço soc@kernel.org geralmente não é o local para discutir os
 patches; portanto, o trabalho enviado para este endereço já deve ser
 considerado aceitável pela comunidade.
 
-Informações para (novos) Submantenedores
+Informações para (novos) submantenedores
 ----------------------------------------
 
 À medida que novas plataformas surgem, elas frequentemente trazem consigo novos
@@ -111,7 +111,7 @@ incompatíveis devem ser claramente apontadas na descrição do patch e no pull
 request, juntamente com o impacto esperado nos usuários existentes, como
 bootloaders ou outros sistemas operacionais.
 
-Dependências de Branch de Driver
+Dependências de branch de driver
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Um problema comum é a sincronização de alterações entre drivers de dispositivos
@@ -146,7 +146,7 @@ Existem várias maneiras de lidar com isso:
 * Adicione definições duplicadas no arquivo devicetree protegidas por uma seção
   ``#ifndef``, removendo-as em um lançamento posterior.
 
-Convenção de Nomenclatura de Devicetree
+Convenção de nomenclatura de Devicetree
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 O esquema geral de nomenclatura para arquivos de devicetree é o seguinte. Os
@@ -166,7 +166,7 @@ que são então integrados em diversas placas diferentes. Para essas plataformas
 Os diretórios geralmente recebem o nome do fornecedor do SoC no momento de sua
 inclusão, o que leva a alguns nomes de diretórios históricos na árvore.
 
-Validando Arquivos de Devicetree
+Validando arquivos de Devicetree
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 ``make dtbs_check`` pode ser usado para validar se os arquivos de devicetree
@@ -182,7 +182,7 @@ Além disso, código novo não deve ter nenhum aviso do
 ``scripts/dtc/dt-check-style`` no modo 'relaxed' e deve ter resolvido a maioria
 dos avisos no modo 'strict' (este último modo pode produzir falsos positivos).
 
-Branches e Pull Requests
+Branches e pull requests
 ~~~~~~~~~~~~~~~~~~~~~~~~
 
 Assim como a árvore SoC principal possui vários branches, espera-se que os
@@ -223,7 +223,7 @@ usando uma tag assinada, em vez de um branch. Esta tag deve conter uma breve
 descrição resumindo as alterações no pull request. Para mais detalhes sobre o
 envio de pull requests, consulte Documentation/maintainer/pull-requests.rst.
 
-Propósito dos Defconfigs
+Propósito dos defconfigs
 ~~~~~~~~~~~~~~~~~~~~~~~~
 
 Defconfigs são usados principalmente pelos desenvolvedores do kernel, porque as
diff --git a/Documentation/translations/pt_BR/process/submitting-patches.rst b/Documentation/translations/pt_BR/process/submitting-patches.rst
index 218a316f7..1076d861c 100644
--- a/Documentation/translations/pt_BR/process/submitting-patches.rst
+++ b/Documentation/translations/pt_BR/process/submitting-patches.rst
@@ -402,7 +402,7 @@ apenas ao reenvio de um patch ou série de patches que não foram
 modificados de forma alguma em relação ao envio anterior.
 
 
-Inclua PATCH no Assunto
+Inclua PATCH no assunto
 -----------------------
 
 Devido ao alto tráfego de e-mails para Linus e para a linux-kernel, é
@@ -671,7 +671,7 @@ formatação adequada do patch pode ser obtida com ``git format-patch``. As
 ferramentas não podem criar o texto necessário, no entanto, portanto, leia as
 instruções abaixo de qualquer maneira.
 
-Linha de Assunto
+Linha de assunto
 ^^^^^^^^^^^^^^^^
 
 A linha de assunto canônica do patch é::
@@ -765,7 +765,7 @@ por exemplo:
 
 	From: Patch Author (Company) <author@example.com>
 
-Corpo da Explicação
+Corpo da explicação
 ^^^^^^^^^^^^^^^^^^^
 
 O corpo da explicação será commitado no changelog
-- 
2.47.3


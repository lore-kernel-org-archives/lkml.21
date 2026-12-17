Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477265;
	b=i/cNaFUWwnAC78peL/NqwjN6efwr9fFkICEux/tuBl5lWRU1DXjO+3DjI0ui45JyINkq
	 Z03o3+bH7UDOGLZ+IluaD9/JSOkph4ozPyZSD+3qlg9jEI5enkpuVfc7QBUynw8NSeDMJ
	 VBypUJU5mWkKSzo9HaXKt4cHS0C6MifOW2Qx7efIvTdwmvz04hFCSuk+W/WTSbaFkun/i
	 XGgF9rQRJPVDyarA6nQ5dgga2UWdA/ODocfwR0LERftar0oPLWMXzpReCG4i2pgYyBR3w
	 my7ab+NJ0IQxWyXp5HPr1ON8A408l7f6bEZcNMN5uwypI3u2ZtWqnsIu8OZ6QMtVhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/yznpbVx7m03UKiYZYsbnTBCPrw9wcn9UDx3eodzDTI=;
	b=gu/98a+mW51OzkrBMb0XDyOB9X4XS8qTErRaOr0G+gLUBvTjmUQpqrpBPeWYG2QdhDRV
	 nig+s7relqMNGgcA+MZwHZ+8TDnQRLAUCo7wkZGkbmawMx74UH7cAPz5kqQun6TeWtV+w
	 M4q7dg7VjYBtz26bpSnba9iAHa3DjAlsZeacBXa6893Fe889u4M6hcVrjwFwHwgrNvgFN
	 5Db00ZKnbuSYYpeeMLggCCzqT2Xf8l+TjMxsEedmEBwbGfmc7VVA3mtiZ0b4vtrg17t9D
	 SamKN8n8ZEuWT5zHethSZTCwmp1JLioZqrwH7NrXeCoD91shwkqB0kpMNuWhdCKpe0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gx4k+TJ4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0661606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0661606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gx4k+TJ4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so705918eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477263; x=1798082063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yznpbVx7m03UKiYZYsbnTBCPrw9wcn9UDx3eodzDTI=;
        b=gx4k+TJ46TtpyACbaS36T4K6I0aScDCYJ1/R9vrn38PyCi9jWdFpux8pwqk4E384jK
         oOLABP+5a0J1eijJ3QS5KGDRRUY5KzlExROshIQcnn2KMvlYo5pZLdInCRrMdqa+KKiZ
         qXbhsudvAiwtqkFB0BcqLAh3usnJ8r6q6WDRXiixs/3Xy1nn5Rg7a99D+RhhvBtHKOiz
         6FgeC1z3FiSwwaR5anBjCTlLXGEacNbJMA+X66WA/zWHcjG+MlXXiH5LepnqCNtsXNWO
         BN44akRiYkpx8uvxm2/flggXRCaxSYp6/QHvXJGh59JEVvZTomrKbhXHjWjFBJ/R+Cbj
         XQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477263; x=1798082063;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yznpbVx7m03UKiYZYsbnTBCPrw9wcn9UDx3eodzDTI=;
        b=aO79Y6uW323u8hkR9xv7ffh1vf7lpDK8TkLcGH4pMOetUuU3iVwKNByUiyxgcsM3tq
         wDBBwEswgpfXsIV8yYWcIadpwsayXzMg8iAhbxVW98SJWS8owsw8Pi8qxayn3kaA53kp
         mOwjDv5UxKX4JG1Ka5CNAfeeIB3PpbbHDT74xNVOjMXrfLrAxdRk1DkiSB2jpVtApMFu
         tX09JUOv22Ri18B6lG2byRHLW46PTSY7DkhtBWM3fwGtk90/dV1bN6B1rYrYi+sU/lAl
         ZwEbffSYaAUWOyWb8sjYEbQf+MC8WCUHzBwRzoGN8CmsHCnl7c9H1y+i/QXUx7Hc6zxA
         3E9Q==
X-Forwarded-Encrypted: i=1; AL+hErEuFY7+JuRoEX6E75v/9sjEno3d3hHuqh+XKiVPO1K8b1vZBB90CZ/idpEdvw6MbekqzZKkO4HLqtRm0nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjI+tYFUGap3W8LU72SVfwoakLhqytEAWuAAITBBhDaQvP6cd/
	+yUnlB9yegFtSPqAPg6QcJbe4CbdWtkLwq4Unz3UswzawVYub+nfGMOi
X-Gm-Gg: AZFdTZdpNZZYQjG9aFgqPUlBf1qM2H0M4HD561dRWSAKXXL4uxK6HXTNeX2cKu0Xj7W
	w3ThvXYbIvvRoT4GlZCsf7qy5/mAkknQUPqDHkBs4jEBayDi8lyH1nXojCslxT1tyb9DRjz/jR2
	x6ZxCwDaEqSv0lqe0DFVzo6C5yeuu3KdnOVBtZ58VP/zsvBW+ewo2Yr4v/kw8zML2vMBltJWsLR
	L7yXRUDk6CAROPlii778hiInts0+2kjjVri9DX1FkxxQmnYwb7Kwz1j1Kzmsqjh2KRFfyOz0tii
	YEmtR5DwU7kVVZV+tbUAw5aZocxmGyqznHvA87snJVjw1y2NBvWglpAzgNtHWFU2MAIFnG4Hqfo
	3Z3DUXBPl00Vb438CCMUMlBpMsN9V6vm86P5kRgEEYTYBQzR5q5FTaCEhcl7Gv8n2aoZSrDAjaB
	+J38rm077tm22WMz5nHGZZQqAXJCa13YzBb9n7pvf3cRGGFZW2EpX4jbtuotAemLEf7JYxRnDbY
	DqW/6bYcnfowrXxqiPoXz4FsV4HfqPPXFeYSEY7hYDu6aeeA+DaFonG9UuZch62luTjqTzIy96w
	iz66rWZpXpe4+ovnxYYM/gnEp/3BeXSr2ruk19clgFPppE03UuNCPw4fkd4upGiSb/lDDek8/IL
	mWp+5U9oCNYwErWxWfA==
X-Received: by 2002:a05:7301:1e95:b0:387:6822:49c with SMTP id 5a478bee46e88-38a72664768mr553058eec.31.1797477260620;
        Wed, 16 Dec 2026 19:14:20 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm4350378eec.23.2026.12.16.19.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:14:20 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH 1/3] docs: translations: pt_BR: wrap long lines at 80 columns
Date: Thu, 17 Dec 2026 00:14:03 -0300
Message-ID: <20261217031405.39730-2-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217031405.39730-1-lucasadramalho@gmail.com>
References: <20261217031405.39730-1-lucasadramalho@gmail.com>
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

Reflow long paragraphs in the admin and process guides to make them
easier to read in a terminal. Adjust code comments and a long link
to fit the same width. Keep the Fixes: examples on one line as
required by the patch submission guide.

Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
---
 .../pt_BR/admin-guide/bootconfig.rst          | 177 +++++----
 .../pt_BR/admin-guide/perf-security.rst       | 225 ++++++-----
 .../pt_BR/process/maintainer-tip.rst          | 311 ++++++++-------
 .../pt_BR/process/management-style.rst        | 263 +++++++------
 .../pt_BR/process/submitting-patches.rst      | 372 +++++++++---------
 5 files changed, 703 insertions(+), 645 deletions(-)

diff --git a/Documentation/translations/pt_BR/admin-guide/bootconfig.rst b/Documentation/translations/pt_BR/admin-guide/bootconfig.rst
index 2914d91ea..906021dbd 100644
--- a/Documentation/translations/pt_BR/admin-guide/bootconfig.rst
+++ b/Documentation/translations/pt_BR/admin-guide/bootconfig.rst
@@ -11,8 +11,8 @@ Visão geral
 
 A configuração de boot expande a linha de comando atual do kernel para suportar
 dados adicionais de chave-valor ao inicializar o kernel de forma eficiente.
-Isso permite que os administradores passem um arquivo de configuração estruturado
-por chaves.
+Isso permite que os administradores passem um arquivo de configuração
+estruturado por chaves.
 
 Sintaxe do arquivo de configuração
 ==================================
@@ -23,17 +23,17 @@ conectados por ``=``. A string de valor deve ser terminada pelos seguintes
 delimitadores descritos abaixo.
 
 Cada palavra-chave deve conter apenas letras do alfabeto, números, traço (``-``)
-ou sublinhado (``_``). E cada valor contém apenas caracteres imprimíveis ou espaços,
-exceto delimitadores como ponto e vírgula (``;``), quebra de linha (``\n``),
-vírgula (``,``), cerquilha (``#``) e chave de fechamento (``}``).
+ou sublinhado (``_``). E cada valor contém apenas caracteres imprimíveis ou
+espaços, exceto delimitadores como ponto e vírgula (``;``), quebra de linha
+(``\n``), vírgula (``,``), cerquilha (``#``) e chave de fechamento (``}``).
 
-Se o ``=`` for seguido por espaços em branco até um desses delimitadores, a chave
-será atribuída a um valor vazio.
+Se o ``=`` for seguido por espaços em branco até um desses delimitadores, a
+chave será atribuída a um valor vazio.
 
-Para arrays, os valores do array são separados por vírgula (``,``), e comentários
-e quebras de linha com nova linha (``\n``) são permitidos entre os valores do array
-para facilitar a legibilidade. Assim, a primeira entrada do array deve estar na
-mesma linha da chave.::
+Para arrays, os valores do array são separados por vírgula (``,``), e
+comentários e quebras de linha com nova linha (``\n``) são permitidos entre os
+valores do array para facilitar a legibilidade. Assim, a primeira entrada do
+array deve estar na mesma linha da chave.::
 
   CHAVE[.PALAVRA[...]] = VALOR[, VALOR2[...]][;]
 
@@ -80,8 +80,8 @@ Por exemplo::
  foo = bar, baz
  foo = qux  # !ERRO! não podemos redefinir a mesma chave
 
-Se você quiser atualizar o valor, deve usar o operador de substituição (override)
-``:=`` explicitamente. Por exemplo::
+Se você quiser atualizar o valor, deve usar o operador de substituição
+(override) ``:=`` explicitamente. Por exemplo::
 
  foo = bar, baz
  foo := qux
@@ -131,8 +131,9 @@ No programa (e em /proc/bootconfig), ele será exibido conforme abaixo::
 Comentários
 -----------
 
-A sintaxe de configuração aceita comentários no estilo shell-script. Os comentários
-iniciados com cerquilha ("#") até a quebra de linha ("\n") serão ignorados.
+A sintaxe de configuração aceita comentários no estilo shell-script. Os
+comentários iniciados com cerquilha ("#") até a quebra de linha ("\n") serão
+ignorados.
 
 ::
 
@@ -148,8 +149,8 @@ Isto é analisado como abaixo::
  bar = 1, 2, 3
 
 Observe que você NÃO pode colocar um comentário ou uma quebra de linha entre o
-valor e o delimitador (``,`` ou ``;``). Isso significa que a seguinte configuração
-possui um erro de sintaxe::
+valor e o delimitador (``,`` ou ``;``). Isso significa que a seguinte
+configuração possui um erro de sintaxe::
 
  key = 1 # comentário
        ,2
@@ -168,8 +169,8 @@ Cada par chave-valor é mostrado em cada linha no seguinte formato::
 Inicializando o kernel com um Boot Config
 =========================================
 
-Existem duas opções para inicializar o kernel com bootconfig: anexar o bootconfig
-à imagem initrd ou embuti-lo no próprio kernel.
+Existem duas opções para inicializar o kernel com bootconfig: anexar o
+bootconfig à imagem initrd ou embuti-lo no próprio kernel.
 
 Anexando um Boot Config ao Initrd
 ---------------------------------
@@ -181,29 +182,32 @@ abaixo.
 
 [initrd][bootconfig][padding][size(le32)][checksum(le32)][#BOOTCONFIG\n]
 
-Os campos de tamanho (size) e checksum são valores de 32 bits sem sinal em little endian.
+Os campos de tamanho (size) e checksum são valores de 32 bits sem sinal em
+little endian.
 
 Quando a configuração de boot é adicionada à imagem do initrd, o tamanho total
 do arquivo é alinhado a 4 bytes. Para preencher a lacuna, caracteres nulos
-(``\0``) serão adicionados. Assim, ``size`` é o comprimento do arquivo bootconfig
-+ bytes de preenchimento.
+(``\0``) serão adicionados. Assim, ``size`` é o comprimento do arquivo
+bootconfig + bytes de preenchimento.
 
 O kernel Linux decodifica a última parte da imagem do initrd na memória para
 obter os dados de configuração de boot.
 Por causa desse método "piggyback", não há necessidade de alterar ou atualizar o
-carregador de inicialização (boot loader) e a própria imagem do kernel, desde que
-o boot loader passe o tamanho correto do arquivo initrd. Se, por qualquer motivo,
-o boot loader passar um tamanho maior, o kernel não conseguirá encontrar os
-dados do bootconfig.
+carregador de inicialização (boot loader) e a própria imagem do kernel, desde
+que o boot loader passe o tamanho correto do arquivo initrd. Se, por qualquer
+motivo, o boot loader passar um tamanho maior, o kernel não conseguirá encontrar
+os dados do bootconfig.
 
 Para realizar esta operação, o kernel Linux fornece o comando ``bootconfig`` sob
 tools/bootconfig, que permite ao administrador aplicar ou excluir o arquivo de
-configuração na/da imagem do initrd. Você pode compilá-lo com o seguinte comando::
+configuração na/da imagem do initrd. Você pode compilá-lo com o seguinte
+comando::
 
  # make -C tools/bootconfig
 
 Para adicionar seu arquivo de configuração de boot à imagem do initrd, execute o
-bootconfig conforme abaixo (dados antigos são removidos automaticamente se existirem)::
+bootconfig conforme abaixo (dados antigos são removidos automaticamente se
+existirem)::
 
  # tools/bootconfig/bootconfig -a your-config /boot/initrd.img-X.Y.Z
 
@@ -211,9 +215,9 @@ Para remover a configuração da imagem, você pode usar a opção -d como abaix
 
  # tools/bootconfig/bootconfig -d /boot/initrd.img-X.Y.Z
 
-Em seguida, adicione "bootconfig" na linha de comando normal do kernel para instruir
-o kernel a procurar pelo bootconfig no final do arquivo initrd.
-Como alternativa, compile seu kernel com a opção Kconfig ``CONFIG_BOOT_CONFIG_FORCE``
+Em seguida, adicione "bootconfig" na linha de comando normal do kernel para
+instruir o kernel a procurar pelo bootconfig no final do arquivo initrd. Como
+alternativa, compile seu kernel com a opção Kconfig ``CONFIG_BOOT_CONFIG_FORCE``
 selecionada.
 
 Embutindo um Boot Config no kernel
@@ -230,9 +234,9 @@ kernel com as seguintes configurações::
 relativo para o arquivo bootconfig a partir da árvore de código-fonte ou da
 árvore de objetos. O kernel o embutirá como o bootconfig padrão.
 
-Assim como ao anexar o bootconfig ao initrd, você precisa da opção ``bootconfig``
-na linha de comando do kernel para habilitar o bootconfig embutido ou,
-alternativamente, compilar seu kernel com a opção Kconfig
+Assim como ao anexar o bootconfig ao initrd, você precisa da opção
+``bootconfig`` na linha de comando do kernel para habilitar o bootconfig
+embutido ou, alternativamente, compilar seu kernel com a opção Kconfig
 ``CONFIG_BOOT_CONFIG_FORCE`` selecionada.
 
 Observe que, mesmo se você definir esta opção, poderá sobrescrever o bootconfig
@@ -248,21 +252,22 @@ tratadores de parâmetros iniciais (early parameters) (``mem=``, ``earlycon=``,
 subárvore ``kernel`` embutida.
 
 A opção ``CONFIG_CMDLINE_FROM_BOOTCONFIG`` resolve isso renderizando a subárvore
-``kernel`` de ``CONFIG_BOOT_CONFIG_EMBED_FILE`` em uma string de cmdline plana em
-tempo de compilação do kernel (via ``tools/bootconfig -C``) e prefixando-a a
+``kernel`` de ``CONFIG_BOOT_CONFIG_EMBED_FILE`` em uma string de cmdline plana
+em tempo de compilação do kernel (via ``tools/bootconfig -C``) e prefixando-a a
 ``boot_command_line`` durante a configuração arquitetural inicial, de modo que
 as chaves fiquem visíveis para ``parse_early_param()``.
 
-A opção requer ``CONFIG_BOOT_CONFIG_EMBED=y``, um ``CONFIG_BOOT_CONFIG_EMBED_FILE``
-não vazio, ``CONFIG_CMDLINE`` vazio e uma arquitetura que selecione
-``CONFIG_ARCH_SUPPORTS_CMDLINE_FROM_BOOTCONFIG``. Atualmente apenas x86 a seleciona;
-em outras arquiteturas, o bootconfig embutido ainda funciona, mas apenas por meio
-do analisador tardio em tempo de execução.
+A opção requer ``CONFIG_BOOT_CONFIG_EMBED=y``, um
+``CONFIG_BOOT_CONFIG_EMBED_FILE`` não vazio, ``CONFIG_CMDLINE`` vazio e uma
+arquitetura que selecione ``CONFIG_ARCH_SUPPORTS_CMDLINE_FROM_BOOTCONFIG``.
+Atualmente apenas x86 a seleciona; em outras arquiteturas, o bootconfig embutido
+ainda funciona, mas apenas por meio do analisador tardio em tempo de execução.
 
 A mesma ativação explícita de ``bootconfig`` se aplica como em outros lugares:
 as chaves renderizadas são prefixadas apenas quando ``bootconfig`` (em qualquer
-forma) aparece na linha de comando do kernel, ou quando ``CONFIG_BOOT_CONFIG_FORCE``
-está definido, cujo padrão é ``y`` quando ``CONFIG_BOOT_CONFIG_EMBED`` está definido.
+forma) aparece na linha de comando do kernel, ou quando
+``CONFIG_BOOT_CONFIG_FORCE`` está definido, cujo padrão é ``y`` quando
+``CONFIG_BOOT_CONFIG_EMBED`` está definido.
 
 Por exemplo, dado::
 
@@ -276,12 +281,13 @@ de comando do carregador de inicialização, com os valores visíveis para os
 tratadores analisados precocemente. Valores separados por vírgula ainda são
 expandidos em múltiplas entradas de linha de comando de acordo com a convenção
 de array do bootconfig -- o ``kernel.earlycon = "uart8250,io,0x3f8"`` embutido
-deve estar entre aspas para resultar em uma única entrada ``earlycon=``, exatamente
-como no analisador em tempo de execução.
+deve estar entre aspas para resultar em uma única entrada ``earlycon=``,
+exatamente como no analisador em tempo de execução.
 
 Se a string renderizada não couber em ``COMMAND_LINE_SIZE`` juntamente com a
 linha de comando existente, o prefixo será ignorado e um erro será registrado,
-de modo que um bootconfig embutido superdimensionado não possa travar a inicialização.
+de modo que um bootconfig embutido superdimensionado não possa travar a
+inicialização.
 
 Interação com outras fontes de linha de comando e bootconfig
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -290,8 +296,8 @@ Com ``CONFIG_CMDLINE_FROM_BOOTCONFIG=y``, a subárvore ``kernel`` renderizada
 comporta-se como uma linha de comando em tempo de compilação (semelhante a
 ``CONFIG_CMDLINE``), e não como uma fonte de bootconfig. Ela é prefixada a
 ``boot_command_line`` em ``setup_arch()``, antes de ``parse_early_param()`` e
-muito antes de o analisador em tempo de execução inspecionar um initrd. As opções
-podem chegar ao kernel a partir de até quatro locais:
+muito antes de o analisador em tempo de execução inspecionar um initrd. As
+opções podem chegar ao kernel a partir de até quatro locais:
 
 - Linha de comando do carregador de inicialização (bootloader): os argumentos
   que o carregador de inicialização passa. A linha de comando embutida é
@@ -310,32 +316,34 @@ podem chegar ao kernel a partir de até quatro locais:
   nenhum bootconfig do initrd estiver presente. Visível em /proc/cmdline e
   /proc/bootconfig.
 
-Assim, com esta opção, os valores ``kernel.*`` embutidos têm precedência sobre os
-valores ``kernel.*`` de um bootconfig do initrd: para parâmetros iniciais, o initrd
-ainda não foi analisado e, para parâmetros comuns, as chaves embutidas chegam mais
-tarde na linha de comando. Se você precisa que um bootconfig do initrd sobrescreva
-as chaves ``kernel.*`` embutidas, deixe esta opção desativada e confie no analisador
-em tempo de execução.
+Assim, com esta opção, os valores ``kernel.*`` embutidos têm precedência sobre
+os valores ``kernel.*`` de um bootconfig do initrd: para parâmetros iniciais, o
+initrd ainda não foi analisado e, para parâmetros comuns, as chaves embutidas
+chegam mais tarde na linha de comando. Se você precisa que um bootconfig do
+initrd sobrescreva as chaves ``kernel.*`` embutidas, deixe esta opção desativada
+e confie no analisador em tempo de execução.
 
 A string renderizada faz parte da linha de comando, portanto aparece em
 /proc/cmdline. Ela deliberadamente não é mostrada em /proc/bootconfig: esse
 arquivo continua relatando a árvore de bootconfig analisada -- o bootconfig do
-initrd se presente, caso contrário o bootconfig embutido -- independentemente de a
-renderização da linha de comando em tempo de compilação estar ativada.
+initrd se presente, caso contrário o bootconfig embutido -- independentemente de
+a renderização da linha de comando em tempo de compilação estar ativada.
 
 Parâmetros do kernel via Boot Config
 ====================================
 
 Além da linha de comando do kernel, a configuração de boot pode ser usada para
-passar os parâmetros do kernel. Todos os pares chave-valor sob a chave ``kernel``
-serão passados diretamente para a linha de comando do kernel. Além disso, os pares
-chave-valor sob ``init`` serão passados para o processo init via linha de comando.
-Os parâmetros são concatenados com a string de linha de comando do kernel fornecida
-pelo usuário na seguinte ordem, de modo que o parâmetro de linha de comando possa
-sobrescrever os parâmetros de bootconfig (isso depende de como o subsistema lida com
-parâmetros, mas em geral, o parâmetro anterior será sobrescrito pelo posterior)::
-
- [bootconfig params][cmdline params] -- [bootconfig init params][cmdline init params]
+passar os parâmetros do kernel. Todos os pares chave-valor sob a chave
+``kernel`` serão passados diretamente para a linha de comando do kernel. Além
+disso, os pares chave-valor sob ``init`` serão passados para o processo init via
+linha de comando. Os parâmetros são concatenados com a string de linha de
+comando do kernel fornecida pelo usuário na seguinte ordem, de modo que o
+parâmetro de linha de comando possa sobrescrever os parâmetros de bootconfig
+(isso depende de como o subsistema lida com parâmetros, mas em geral, o
+parâmetro anterior será sobrescrito pelo posterior)::
+
+ [bootconfig params][cmdline params] -- [bootconfig init params][cmdline init
+ params]
 
 Aqui está um exemplo de arquivo bootconfig para parâmetros de kernel/init::
 
@@ -362,18 +370,18 @@ A linha de comando final do kernel será a seguinte::
 Limitações do arquivo de configuração
 =====================================
 
-Atualmente, o tamanho máximo da configuração é de 32 KB e o total de palavras-chave
-(não entradas de chave-valor) deve ser inferior a 1024 nós.
-Nota: este não é o número de entradas, mas de nós; uma entrada deve consumir mais
-de 2 nós (uma palavra-chave e um valor). Portanto, teoricamente, haverá até 512
-pares chave-valor. Se as chaves contiverem 3 palavras em média, poderá conter 256
-pares chave-valor. Na maioria dos casos, o número de itens de configuração estará
-abaixo de 100 entradas e será menor que 8 KB, o que seria suficiente.
-Se o número de nós exceder 1024, o analisador retornará um erro mesmo se o tamanho
+Atualmente, o tamanho máximo da configuração é de 32 KB e o total de
+palavras-chave (não entradas de chave-valor) deve ser inferior a 1024 nós. Nota:
+este não é o número de entradas, mas de nós; uma entrada deve consumir mais de 2
+nós (uma palavra-chave e um valor). Portanto, teoricamente, haverá até 512 pares
+chave-valor. Se as chaves contiverem 3 palavras em média, poderá conter 256
+pares chave-valor. Na maioria dos casos, o número de itens de configuração
+estará abaixo de 100 entradas e será menor que 8 KB, o que seria suficiente. Se
+o número de nós exceder 1024, o analisador retornará um erro mesmo se o tamanho
 do arquivo for menor que 32 KB. (Observe que esse tamanho máximo não inclui os
-caracteres nulos de preenchimento.)
-De qualquer forma, como o comando bootconfig verifica isso ao anexar uma configuração
-de boot à imagem initrd, o usuário pode perceber antes da inicialização.
+caracteres nulos de preenchimento.) De qualquer forma, como o comando bootconfig
+verifica isso ao anexar uma configuração de boot à imagem initrd, o usuário pode
+perceber antes da inicialização.
 
 
 APIs do Bootconfig
@@ -382,11 +390,11 @@ APIs do Bootconfig
 O usuário pode consultar ou iterar sobre pares chave-valor; também é possível
 encontrar um nó de chave raiz (prefixo) e encontrar chaves-valores sob esse nó.
 
-Se você tiver uma string de chave, poderá consultar o valor diretamente com a chave
-usando xbc_find_value(). Se quiser saber quais chaves existem no bootconfig, pode
-usar xbc_for_each_key_value() para iterar sobre os pares chave-valor.
-Observe que você precisa usar xbc_array_for_each_value() para acessar o valor de
-cada array, por exemplo::
+Se você tiver uma string de chave, poderá consultar o valor diretamente com a
+chave usando xbc_find_value(). Se quiser saber quais chaves existem no
+bootconfig, pode usar xbc_for_each_key_value() para iterar sobre os pares
+chave-valor. Observe que você precisa usar xbc_array_for_each_value() para
+acessar o valor de cada array, por exemplo::
 
  vnode = NULL;
  xbc_find_value("key.word", &vnode);
@@ -396,8 +404,8 @@ cada array, por exemplo::
     }
 
 Se você quiser focar em chaves que tenham uma string de prefixo, pode usar
-xbc_find_node() para encontrar um nó pela string de prefixo e iterar pelas chaves
-sob o nó de prefixo com xbc_node_for_each_key_value().
+xbc_find_node() para encontrar um nó pela string de prefixo e iterar pelas
+chaves sob o nó de prefixo com xbc_node_for_each_key_value().
 
 Mas o uso mais típico é obter o valor nomeado sob o prefixo ou obter o array
 nomeado sob o prefixo, como abaixo::
@@ -409,7 +417,8 @@ nomeado sob o prefixo, como abaixo::
     ...
  }
 
-Isso acessa um valor de "key.prefix.option" e um array de "key.prefix.array-option".
+Isso acessa um valor de "key.prefix.option" e um array de
+"key.prefix.array-option".
 
 O bloqueio (locking) não é necessário, pois após a inicialização, a configuração
 torna-se somente leitura. Todos os dados e chaves devem ser copiados se você
diff --git a/Documentation/translations/pt_BR/admin-guide/perf-security.rst b/Documentation/translations/pt_BR/admin-guide/perf-security.rst
index 7af45868a..feea21c6d 100644
--- a/Documentation/translations/pt_BR/admin-guide/perf-security.rst
+++ b/Documentation/translations/pt_BR/admin-guide/perf-security.rst
@@ -23,28 +23,30 @@ categorias:
    monitoramento de desempenho incluindo tempo de experimento, configuração de
    eventos, parâmetros de linha de comando do Perf, etc.
 
-2. Caminhos de módulos de usuário e de kernel e seus endereços de carregamento com
-   tamanhos, nomes de processos e threads com seus PIDs e TIDs, registros de data
-   e hora (timestamps) para eventos capturados de hardware e software.
-
-3. Conteúdo de contadores de software do kernel (por exemplo, para trocas de contexto,
-   falhas de página, migrações de CPU), contadores arquiteturais de desempenho de
-   hardware (PMC) [8]_ e registradores específicos de modelo (MSR) [9]_ que fornecem
-   métricas de execução para várias partes monitoradas do sistema (por exemplo,
-   controlador de memória (IMC), interconexão (QPI/UPI) ou contadores uncore
-   periféricos (PCIe)) sem atribuição direta a qualquer estado de contexto de execução.
+2. Caminhos de módulos de usuário e de kernel e seus endereços de carregamento
+   com tamanhos, nomes de processos e threads com seus PIDs e TIDs, registros de
+   data e hora (timestamps) para eventos capturados de hardware e software.
+
+3. Conteúdo de contadores de software do kernel (por exemplo, para trocas de
+   contexto, falhas de página, migrações de CPU), contadores arquiteturais de
+   desempenho de hardware (PMC) [8]_ e registradores específicos de modelo (MSR)
+   [9]_ que fornecem métricas de execução para várias partes monitoradas do
+   sistema (por exemplo, controlador de memória (IMC), interconexão (QPI/UPI) ou
+   contadores uncore periféricos (PCIe)) sem atribuição direta a qualquer estado
+   de contexto de execução.
 
 4. Conteúdo de registradores de contexto de execução arquiteturais (por exemplo,
    RIP, RSP, RBP em x86_64), endereços de memória e dados de espaço de usuário
    e de kernel de processos, conteúdo de vários MSRs arquiteturais que capturam
    dados desta categoria.
 
-Dados que pertencem à quarta categoria podem conter potencialmente dados confidenciais
-do processo. Se as PMUs em alguns modos de monitoramento capturam valores de registradores
-de contexto de execução ou dados da memória do processo, o acesso a esses modos de
-monitoramento precisa ser ordenado e protegido adequadamente. Portanto, as operações de
-monitoramento de desempenho e observabilidade do perf_events são objeto de gerenciamento
-de controle de acesso de segurança [5]_ .
+Dados que pertencem à quarta categoria podem conter potencialmente dados
+confidenciais do processo. Se as PMUs em alguns modos de monitoramento capturam
+valores de registradores de contexto de execução ou dados da memória do
+processo, o acesso a esses modos de monitoramento precisa ser ordenado e
+protegido adequadamente. Portanto, as operações de monitoramento de desempenho e
+observabilidade do perf_events são objeto de gerenciamento de controle de acesso
+de segurança [5]_ .
 
 Controle de acesso do perf_events
 ---------------------------------
@@ -57,9 +59,9 @@ ignoram todas as verificações de permissão de segurança do kernel, de modo q
 o monitoramento de desempenho do perf_events está totalmente disponível para
 processos privilegiados sem restrições de acesso, escopo e recursos.
 
-Processos não privilegiados estão sujeitos a uma verificação completa de permissão
-de segurança com base nas credenciais do processo [5]_ (geralmente: UID efetivo,
-GID efetivo e lista de grupos suplementares).
+Processos não privilegiados estão sujeitos a uma verificação completa de
+permissão de segurança com base nas credenciais do processo [5]_ (geralmente:
+UID efetivo, GID efetivo e lista de grupos suplementares).
 
 O Linux divide os privilégios tradicionalmente associados ao superusuário em
 unidades distintas, conhecidas como capacidades (capabilities) [6]_ , que podem
@@ -69,21 +71,21 @@ arquivos de usuários não privilegiados.
 Processos não privilegiados com a capacidade CAP_PERFMON habilitada são tratados
 como processos privilegiados em relação às operações de monitoramento de
 desempenho e observabilidade do perf_events, contornando, assim, as verificações
-de permissões de *escopo* no kernel. A CAP_PERFMON implementa o princípio do menor
-privilégio [13]_ (POSIX 1003.1e: 2.2.2.39) para operações de monitoramento de
-desempenho e observabilidade no kernel e fornece uma abordagem segura para o
+de permissões de *escopo* no kernel. A CAP_PERFMON implementa o princípio do
+menor privilégio [13]_ (POSIX 1003.1e: 2.2.2.39) para operações de monitoramento
+de desempenho e observabilidade no kernel e fornece uma abordagem segura para o
 monitoramento de desempenho e observabilidade no sistema.
 
-Por motivos de compatibilidade retroativa, o acesso às operações de monitoramento
-e observabilidade do perf_events também é aberto para processos privilegiados com
-CAP_SYS_ADMIN, mas o uso de CAP_SYS_ADMIN para casos de uso de monitoramento e
-observabilidade seguros é desencorajado em relação à capacidade CAP_PERFMON.
-Se os registros de auditoria do sistema [14]_ para um processo usando a API de
-chamada de sistema perf_events contiverem registros de negação para a obtenção de
-ambas as capacidades CAP_PERFMON e CAP_SYS_ADMIN, fornecer ao processo apenas a
-capacidade CAP_PERFMON é recomendado como a abordagem segura preferida para resolver
-o log duplo de negação de acesso relacionado ao uso de monitoramento de desempenho
-e observabilidade.
+Por motivos de compatibilidade retroativa, o acesso às operações de
+monitoramento e observabilidade do perf_events também é aberto para processos
+privilegiados com CAP_SYS_ADMIN, mas o uso de CAP_SYS_ADMIN para casos de uso de
+monitoramento e observabilidade seguros é desencorajado em relação à capacidade
+CAP_PERFMON. Se os registros de auditoria do sistema [14]_ para um processo
+usando a API de chamada de sistema perf_events contiverem registros de negação
+para a obtenção de ambas as capacidades CAP_PERFMON e CAP_SYS_ADMIN, fornecer ao
+processo apenas a capacidade CAP_PERFMON é recomendado como a abordagem segura
+preferida para resolver o log duplo de negação de acesso relacionado ao uso de
+monitoramento de desempenho e observabilidade.
 
 Antes do Linux v5.9, processos não privilegiados que usavam a chamada de sistema
 perf_events também estavam sujeitos à verificação do modo de acesso ptrace
@@ -96,22 +98,23 @@ processos executem operações de monitoramento de desempenho e observabilidade.
 Outras capacidades concedidas a processos não privilegiados podem efetivamente
 permitir a captura de dados adicionais necessários para análises posteriores de
 desempenho de processos monitorados ou do sistema. Por exemplo, a capacidade
-CAP_SYSLOG permite a leitura de endereços de memória do espaço de kernel a partir
-do arquivo /proc/kallsyms.
+CAP_SYSLOG permite a leitura de endereços de memória do espaço de kernel a
+partir do arquivo /proc/kallsyms.
 
 Grupos de usuários privilegiados do Perf
 ----------------------------------------
 
 Mecanismos de capacidades, arquivos privilegiados desprovidos de capacidade
 (capability-dumb) [6]_, ACLs de sistema de arquivos [10]_ e o utilitário
-sudo [15]_ podem ser usados para criar grupos dedicados de usuários privilegiados
-do Perf com permissão para executar monitoramento de desempenho e observabilidade
-sem limites. As etapas a seguir podem ser seguidas para criar esses grupos de
-usuários privilegiados do Perf.
+sudo [15]_ podem ser usados para criar grupos dedicados de usuários
+privilegiados do Perf com permissão para executar monitoramento de desempenho e
+observabilidade sem limites. As etapas a seguir podem ser seguidas para criar
+esses grupos de usuários privilegiados do Perf.
 
 1. Crie o grupo perf_users de usuários privilegiados do Perf, atribua o grupo
-   perf_users ao executável da ferramenta Perf e restrinja o acesso ao executável
-   para outros usuários no sistema que não estejam no grupo perf_users:
+   perf_users ao executável da ferramenta Perf e restrinja o acesso ao
+   executável para outros usuários no sistema que não estejam no grupo
+   perf_users:
 
 ::
 
@@ -137,27 +140,29 @@ usuários privilegiados do Perf.
    # getcap perf
    perf = cap_sys_ptrace,cap_syslog,cap_perfmon+ep
 
-Se a libcap [16]_ instalada ainda não oferecer suporte a "cap_perfmon", use "38",
-ou seja:
+Se a libcap [16]_ instalada ainda não oferecer suporte a "cap_perfmon", use
+"38", ou seja:
 
 ::
 
    # setcap "38,cap_ipc_lock,cap_sys_ptrace,cap_syslog=ep" perf
 
 Observe que você pode precisar incluir 'cap_ipc_lock' na combinação para
-ferramentas como 'perf top'; alternativamente, use 'perf top -m N' para reduzir a
-memória que ele usa para o buffer de anel (ring buffer) do perf; consulte a seção
-de alocação de memória abaixo.
+ferramentas como 'perf top'; alternativamente, use 'perf top -m N' para reduzir
+a memória que ele usa para o buffer de anel (ring buffer) do perf; consulte a
+seção de alocação de memória abaixo.
 
-O uso de uma libcap sem suporte a CAP_PERFMON fará com que cap_get_flag(caps, 38,
-CAP_EFFECTIVE, &val) falhe, o que fará com que o evento padrão seja 'cycles:u',
-portanto, como solução alternativa, solicite explicitamente o evento 'cycles', ou seja:
+O uso de uma libcap sem suporte a CAP_PERFMON fará com que cap_get_flag(caps,
+38, CAP_EFFECTIVE, &val) falhe, o que fará com que o evento padrão seja
+'cycles:u', portanto, como solução alternativa, solicite explicitamente o evento
+'cycles', ou seja:
 
 ::
 
   # perf top -e cycles
 
-Para obter amostras do kernel e do usuário com um binário do perf com apenas CAP_PERFMON.
+Para obter amostras do kernel e do usuário com um binário do perf com apenas
+CAP_PERFMON.
 
 Como resultado, os membros do grupo perf_users são capazes de conduzir
 monitoramento de desempenho e observabilidade utilizando a funcionalidade do
@@ -170,9 +175,9 @@ nosuid ou atributos estendidos não são suportados pelo sistema de arquivos), a
 criação de um ambiente privilegiado por capacidades, naturalmente um shell, é
 possível. O shell fornece aos processos herdados a CAP_PERFMON e outras
 capacidades necessárias para que operações de monitoramento de desempenho e
-observabilidade estejam disponíveis no ambiente sem limites. O acesso ao ambiente
-pode ser aberto via utilitário sudo apenas para membros do grupo perf_users. Para
-criar tal ambiente:
+observabilidade estejam disponíveis no ambiente sem limites. O acesso ao
+ambiente pode ser aberto via utilitário sudo apenas para membros do grupo
+perf_users. Para criar tal ambiente:
 
 1. Crie um script shell que utilize o utilitário capsh [16]_ para atribuir a
    CAP_PERFMON e outras capacidades necessárias no conjunto de capacidades
@@ -198,14 +203,16 @@ criar tal ambiente:
    %perf_users    ALL=/usr/local/bin/perf.shell
 
 3. Verifique se os membros do grupo perf_users têm acesso ao shell privilegiado
-   e têm a CAP_PERFMON e outras capacidades necessárias habilitadas nos conjuntos
-   de capacidades permitidas (permitted), efetivas (effective) e ambiente (ambient)
-   de um processo herdado:
+   e têm a CAP_PERFMON e outras capacidades necessárias habilitadas nos
+   conjuntos de capacidades permitidas (permitted), efetivas (effective) e
+   ambiente (ambient) de um processo herdado:
 
 ::
 
   $ id
-  uid=1003(capsh_test) gid=1004(capsh_test) groups=1004(capsh_test),1000(perf_users) context=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023
+  uid=1003(capsh_test) gid=1004(capsh_test)
+  groups=1004(capsh_test),1000(perf_users)
+  context=unconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023
   $ sudo perf.shell
   [sudo] password for capsh_test:
   $ grep Cap /proc/self/status
@@ -234,34 +241,35 @@ privilegiados é governado pela configuração perf_event_paranoid [2]_ :
 -1:
      Não impõe restrições de *escopo* e *acesso* ao uso do monitoramento de
      desempenho do perf_events. O limite de travamento perf_event_mlock_kb [2]_
-     por usuário e por CPU é ignorado ao alocar buffers de memória para armazenar
-     dados de desempenho. Este é o modo menos seguro, pois o *escopo* monitorado
-     permitido é maximizado e nenhum limite específico do perf_events é imposto
-     aos *recursos* alocados para o monitoramento de desempenho.
+     por usuário e por CPU é ignorado ao alocar buffers de memória para
+     armazenar dados de desempenho. Este é o modo menos seguro, pois o *escopo*
+     monitorado permitido é maximizado e nenhum limite específico do perf_events
+     é imposto aos *recursos* alocados para o monitoramento de desempenho.
 
 >=0:
      O *escopo* inclui o monitoramento de desempenho por processo e em todo o
      sistema, mas exclui o monitoramento de tracepoints brutos e tracepoints de
      funções do ftrace. Eventos de CPU e do sistema ocorridos durante a execução
-     no espaço de usuário ou no espaço de kernel podem ser monitorados e capturados
-     para análise posterior. O limite de travamento perf_event_mlock_kb por usuário
-     e por CPU é imposto, mas ignorado para processos não privilegiados com a
-     capacidade CAP_IPC_LOCK [6]_ .
+     no espaço de usuário ou no espaço de kernel podem ser monitorados e
+     capturados para análise posterior. O limite de travamento
+     perf_event_mlock_kb por usuário e por CPU é imposto, mas ignorado para
+     processos não privilegiados com a capacidade CAP_IPC_LOCK [6]_ .
 
 >=1:
-     O *escopo* inclui apenas o monitoramento de desempenho por processo e exclui
-     o monitoramento de desempenho em todo o sistema. Eventos de CPU e do sistema
-     ocorridos durante a execução no espaço de usuário ou no espaço de kernel podem
-     ser monitorados e capturados para análise posterior. O limite de travamento
-     perf_event_mlock_kb por usuário e por CPU é imposto, mas ignorado para
-     processos não privilegiados com a capacidade CAP_IPC_LOCK.
+     O *escopo* inclui apenas o monitoramento de desempenho por processo e
+     exclui o monitoramento de desempenho em todo o sistema. Eventos de CPU e do
+     sistema ocorridos durante a execução no espaço de usuário ou no espaço de
+     kernel podem ser monitorados e capturados para análise posterior. O limite
+     de travamento perf_event_mlock_kb por usuário e por CPU é imposto, mas
+     ignorado para processos não privilegiados com a capacidade CAP_IPC_LOCK.
 
 >=2:
-     O *escopo* inclui apenas o monitoramento de desempenho por processo. Eventos
-     de CPU e do sistema ocorridos durante a execução apenas no espaço de usuário
-     podem ser monitorados e capturados para análise posterior. O limite de
-     travamento perf_event_mlock_kb por usuário e por CPU é imposto, mas ignorado
-     para processos não privilegiados com a capacidade CAP_IPC_LOCK.
+     O *escopo* inclui apenas o monitoramento de desempenho por processo.
+     Eventos de CPU e do sistema ocorridos durante a execução apenas no espaço
+     de usuário podem ser monitorados e capturados para análise posterior. O
+     limite de travamento perf_event_mlock_kb por usuário e por CPU é imposto,
+     mas ignorado para processos não privilegiados com a capacidade
+     CAP_IPC_LOCK.
 
 Controle de recursos
 --------------------
@@ -269,43 +277,46 @@ Controle de recursos
 Descritores de arquivo abertos
 ++++++++++++++++++++++++++++++
 
-A API de chamada de sistema perf_events [2]_ aloca descritores de arquivo para cada
-evento de PMU configurado. Descritores de arquivos abertos são um recurso contabilizado
-por processo e governado pelo limite RLIMIT_NOFILE [11]_ (ulimit -n), que geralmente é
-derivado do processo do shell de login. Ao configurar a coleta do Perf para uma longa
-lista de eventos em um sistema de servidor grande, esse limite pode ser facilmente
-atingido, impedindo a configuração de monitoramento necessária. O limite RLIMIT_NOFILE
-pode ser aumentado por usuário modificando o conteúdo do arquivo limits.conf [12]_ .
-Normalmente, uma sessão de amostragem do Perf (perf record) requer uma quantidade de
-descritores de arquivos perf_event abertos que não seja inferior ao número de eventos
+A API de chamada de sistema perf_events [2]_ aloca descritores de arquivo para
+cada evento de PMU configurado. Descritores de arquivos abertos são um recurso
+contabilizado por processo e governado pelo limite RLIMIT_NOFILE [11]_ (ulimit
+-n), que geralmente é derivado do processo do shell de login. Ao configurar a
+coleta do Perf para uma longa lista de eventos em um sistema de servidor grande,
+esse limite pode ser facilmente atingido, impedindo a configuração de
+monitoramento necessária. O limite RLIMIT_NOFILE pode ser aumentado por usuário
+modificando o conteúdo do arquivo limits.conf [12]_ . Normalmente, uma sessão de
+amostragem do Perf (perf record) requer uma quantidade de descritores de
+arquivos perf_event abertos que não seja inferior ao número de eventos
 monitorados multiplicado pelo número de CPUs monitoradas.
 
 Alocação de memória
 +++++++++++++++++++
 
-A quantidade de memória disponível para processos de usuário para captura de dados
-de monitoramento de desempenho é governada pela configuração perf_event_mlock_kb [2]_ .
-Esta configuração de recurso específica do perf_event define os limites gerais de
-memória por CPU permitidos para mapeamento pelos processos de usuário para executar
-o monitoramento de desempenho. A configuração essencialmente estende o limite
-RLIMIT_MEMLOCK [11]_ , mas apenas para regiões de memória mapeadas especificamente
-para a captura de eventos de desempenho monitorados e dados relacionados.
-
-Por exemplo, se uma máquina tiver oito núcleos e o limite perf_event_mlock_kb estiver
-definido como 516 KiB, então um processo de usuário receberá 516 KiB * 8 = 4128 KiB
-de memória acima do limite RLIMIT_MEMLOCK (ulimit -l) para buffers mmap do perf_event.
-Em particular, isso significa que, se o usuário desejar iniciar dois ou mais processos
-de monitoramento de desempenho, ele deverá distribuir manualmente os 4128 KiB disponíveis
-entre os processos de monitoramento, por exemplo, usando a opção do modo de gravação
---mmap-pages do Perf. Caso contrário, o primeiro processo de monitoramento de desempenho
-iniciado alocará todos os 4128 KiB disponíveis e os outros processos falharão em prosseguir
-devido à falta de memória.
-
-As restrições de recursos RLIMIT_MEMLOCK e perf_event_mlock_kb são ignoradas para
-processos com a capacidade CAP_IPC_LOCK. Assim, usuários privilegiados de
-perf_events/Perf podem receber memória acima das restrições para fins de monitoramento
-de desempenho de perf_events/Perf fornecendo a capacidade CAP_IPC_LOCK ao executável
-do Perf.
+A quantidade de memória disponível para processos de usuário para captura de
+dados de monitoramento de desempenho é governada pela configuração
+perf_event_mlock_kb [2]_ . Esta configuração de recurso específica do perf_event
+define os limites gerais de memória por CPU permitidos para mapeamento pelos
+processos de usuário para executar o monitoramento de desempenho. A configuração
+essencialmente estende o limite RLIMIT_MEMLOCK [11]_ , mas apenas para regiões
+de memória mapeadas especificamente para a captura de eventos de desempenho
+monitorados e dados relacionados.
+
+Por exemplo, se uma máquina tiver oito núcleos e o limite perf_event_mlock_kb
+estiver definido como 516 KiB, então um processo de usuário receberá 516 KiB * 8
+= 4128 KiB de memória acima do limite RLIMIT_MEMLOCK (ulimit -l) para buffers
+mmap do perf_event. Em particular, isso significa que, se o usuário desejar
+iniciar dois ou mais processos de monitoramento de desempenho, ele deverá
+distribuir manualmente os 4128 KiB disponíveis entre os processos de
+monitoramento, por exemplo, usando a opção do modo de gravação --mmap-pages do
+Perf. Caso contrário, o primeiro processo de monitoramento de desempenho
+iniciado alocará todos os 4128 KiB disponíveis e os outros processos falharão em
+prosseguir devido à falta de memória.
+
+As restrições de recursos RLIMIT_MEMLOCK e perf_event_mlock_kb são ignoradas
+para processos com a capacidade CAP_IPC_LOCK. Assim, usuários privilegiados de
+perf_events/Perf podem receber memória acima das restrições para fins de
+monitoramento de desempenho de perf_events/Perf fornecendo a capacidade
+CAP_IPC_LOCK ao executável do Perf.
 
 Bibliografia
 ------------
diff --git a/Documentation/translations/pt_BR/process/maintainer-tip.rst b/Documentation/translations/pt_BR/process/maintainer-tip.rst
index e583bad42..441be0aeb 100644
--- a/Documentation/translations/pt_BR/process/maintainer-tip.rst
+++ b/Documentation/translations/pt_BR/process/maintainer-tip.rst
@@ -7,9 +7,10 @@ O que é a árvore tip?
 ---------------------
 
 A árvore tip é uma coleção de vários subsistemas e áreas de
-desenvolvimento. A árvore tip é tanto uma árvore de desenvolvimento direto quanto uma
-árvore de agregação para várias árvores de sub-mantenedores. A URL gitweb da árvore tip
-é: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git
+desenvolvimento. A árvore tip é tanto uma árvore de desenvolvimento direto
+quanto uma árvore de agregação para várias árvores de sub-mantenedores. A URL
+gitweb da árvore tip é:
+https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git
 
 A árvore tip contém os seguintes subsistemas:
 
@@ -22,15 +23,15 @@ A árvore tip contém os seguintes subsistemas:
      patches do KVM e XEN específicos para x86.
 
      Alguns subsistemas x86 têm seus próprios mantenedores além dos
-     mantenedores gerais do x86. Por favor, envie Cc para os mantenedores gerais do x86 em
-     patches que toquem em arquivos em arch/x86, mesmo quando não forem indicados
-     pelo arquivo MAINTAINER.
+     mantenedores gerais do x86. Por favor, envie Cc para os mantenedores gerais
+     do x86 em patches que toquem em arquivos em arch/x86, mesmo quando não
+     forem indicados pelo arquivo MAINTAINER.
 
      Note que ``x86@kernel.org`` não é uma lista de discussão. É meramente um
-     alias de e-mail que distribui mensagens para a equipe de mantenedores de nível superior
-     do x86. Por favor, sempre envie Cc para a lista de discussão do Linux Kernel (LKML)
-     ``linux-kernel@vger.kernel.org``, caso contrário, seu e-mail acabará apenas nas
-     caixas de entrada privadas dos mantenedores.
+     alias de e-mail que distribui mensagens para a equipe de mantenedores de
+     nível superior do x86. Por favor, sempre envie Cc para a lista de discussão
+     do Linux Kernel (LKML) ``linux-kernel@vger.kernel.org``, caso contrário,
+     seu e-mail acabará apenas nas caixas de entrada privadas dos mantenedores.
 
    - **Scheduler**
 
@@ -49,9 +50,9 @@ A árvore tip contém os seguintes subsistemas:
 
      - o desenvolvimento do núcleo de interrupções ocorre na branch irq/core
 
-     - o desenvolvimento do driver de chip de interrupção também ocorre na branch
-       irq/core, mas os patches geralmente são aplicados em uma árvore de mantenedor
-       separada e depois agregados na irq/core
+     - o desenvolvimento do driver de chip de interrupção também ocorre na
+       branch irq/core, mas os patches geralmente são aplicados em uma árvore de
+       mantenedor separada e depois agregados na irq/core
 
    - **Tempo, timers, timekeeping, NOHZ e drivers de chip relacionados**:
 
@@ -60,10 +61,11 @@ A árvore tip contém os seguintes subsistemas:
        uma árvore de mantenedor separada e depois agregados na timers/core
 
      - o desenvolvimento do driver clocksource/event ocorre na branch
-       timers/core, mas os patches são em sua maioria aplicados em uma árvore de mantenedor
-       separada e depois agregados na timers/core
+       timers/core, mas os patches são em sua maioria aplicados em uma árvore de
+       mantenedor separada e depois agregados na timers/core
 
-   - **Núcleo de contadores de desempenho, suporte a arquitetura e ferramentas**:
+   - **Núcleo de contadores de desempenho, suporte a arquitetura e
+     ferramentas**:
 
      - o desenvolvimento do núcleo perf e suporte a arquitetura ocorre na
        branch perf/core
@@ -85,8 +87,8 @@ A árvore tip contém os seguintes subsistemas:
 
    - **RCU**
 
-     O desenvolvimento do RCU ocorre na árvore linux-rcu. As mudanças resultantes
-     são agregadas na branch core/rcu da árvore tip.
+     O desenvolvimento do RCU ocorre na árvore linux-rcu. As mudanças
+     resultantes são agregadas na branch core/rcu da árvore tip.
 
    - **Vários componentes de código do núcleo**:
 
@@ -117,9 +119,9 @@ Assunto do patch
 
 O formato preferido da árvore tip para prefixos de assunto do patch é
 'subsys/component:', ex. 'x86/apic:', 'x86/mm/fault:', 'sched/fair:',
-'genirq/core:'. Por favor, não use nomes de arquivos ou caminhos de arquivos completos como
-prefixo. 'git log path/to/file' deve lhe dar uma dica razoável na maioria
-dos casos.
+'genirq/core:'. Por favor, não use nomes de arquivos ou caminhos de arquivos
+completos como prefixo. 'git log path/to/file' deve lhe dar uma dica razoável na
+maioria dos casos.
 
 A descrição condensada do patch na linha de assunto deve começar com uma
 letra maiúscula e deve ser escrita em tom imperativo.
@@ -148,24 +150,25 @@ Exemplos para ilustração:
 
     x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante hot cpu
 
-    Quando uma CPU está morrendo, cancelamos o worker e agendamos um novo worker em uma
-    CPU diferente no mesmo domínio. Mas se o timer já está prestes a
+    Quando uma CPU está morrendo, cancelamos o worker e agendamos um novo worker
+    em uma CPU diferente no mesmo domínio. Mas se o timer já está prestes a
     expirar (digamos 0.99s) então essencialmente dobramos o intervalo.
 
     Modificamos o tratamento de hot cpu para cancelar o trabalho atrasado na cpu
-    que está morrendo e executar o worker imediatamente em uma cpu diferente no mesmo domínio. Não
-    fazemos o flush do worker porque o worker de overflow do MBM reagenda o
-    worker na mesma CPU e escaneia a domain->cpu_mask para obter o ponteiro
-    do domínio.
+    que está morrendo e executar o worker imediatamente em uma cpu diferente no
+    mesmo domínio. Não fazemos o flush do worker porque o worker de overflow do
+    MBM reagenda o worker na mesma CPU e escaneia a domain->cpu_mask para obter
+    o ponteiro do domínio.
 
   Versão melhorada::
 
-    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante hotplug de CPU
+    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante hotplug
+    de CPU
 
-    Quando uma CPU está morrendo, o worker de overflow é cancelado e reagendado em uma
-    CPU diferente no mesmo domínio. Mas se o timer já estiver prestes a
-    expirar isso essencialmente dobra o intervalo, o que pode resultar em um overflow
-    não detectado.
+    Quando uma CPU está morrendo, o worker de overflow é cancelado e reagendado
+    em uma CPU diferente no mesmo domínio. Mas se o timer já estiver prestes a
+    expirar isso essencialmente dobra o intervalo, o que pode resultar em um
+    overflow não detectado.
 
     Cancele o worker de overflow e reagende-o imediatamente em uma CPU diferente
     no mesmo domínio. O trabalho também poderia sofrer um flush, mas isso iria
@@ -178,22 +181,23 @@ Exemplos para ilustração:
     Se cpu_timer_sample_group retornar -EINVAL, ela não terá escrito em
     *sample. Checar o valor de retorno de cpu_timer_sample_group previne o
     uso potencial de um valor não inicializado de now no bloco seguinte.
-    Dado um clock_idx inválido, o código anterior poderia caso contrário sobrescrever
-    *oldval de maneira indefinida. Isso agora é prevenido. Também exploramos
-    o curto-circuito do && para amostrar o timer apenas se o resultado for
-    realmente usado para atualizar *oldval.
+    Dado um clock_idx inválido, o código anterior poderia caso contrário
+    sobrescrever *oldval de maneira indefinida. Isso agora é prevenido. Também
+    exploramos o curto-circuito do && para amostrar o timer apenas se o
+    resultado for realmente usado para atualizar *oldval.
 
   Versão melhorada::
 
     posix-cpu-timers: Tornar set_process_cpu_timer() mais robusto
 
     Como o valor de retorno de cpu_timer_sample_group() não é checado,
-    compiladores e checadores estáticos podem legitimamente avisar sobre um uso potencial
-    da variável não inicializada 'now'. Isso não é um problema de tempo de execução pois todos
-    os locais de chamada passam ids de clock válidos.
+    compiladores e checadores estáticos podem legitimamente avisar sobre um uso
+    potencial da variável não inicializada 'now'. Isso não é um problema de
+    tempo de execução pois todos os locais de chamada passam ids de clock
+    válidos.
 
-    Além disso, cpu_timer_sample_group() é invocado incondicionalmente mesmo quando o
-    resultado não é usado porque *oldval é NULL.
+    Além disso, cpu_timer_sample_group() é invocado incondicionalmente mesmo
+    quando o resultado não é usado porque *oldval é NULL.
 
     Torne a invocação condicional e cheque o valor de retorno.
 
@@ -210,9 +214,9 @@ Exemplos para ilustração:
     Renomeie para ser mais genérica.
 
 
-Para cenários complexos, especialmente condições de corrida (race conditions) e problemas
-de ordenação de memória, é valioso descrever o cenário com uma tabela que mostra
-o paralelismo e a ordem temporal dos eventos. Aqui está um exemplo::
+Para cenários complexos, especialmente condições de corrida (race conditions) e
+problemas de ordenação de memória, é valioso descrever o cenário com uma tabela
+que mostra o paralelismo e a ordem temporal dos eventos. Aqui está um exemplo::
 
     CPU0                            CPU1
     free_irq(X)                     interrupt X
@@ -272,12 +276,12 @@ seguinte esquema de ordenação de tags:
  - Fixes: 12+char-SHA1 ("sub/sys: Original subject line")
 
    Uma tag Fixes deve ser adicionada mesmo para alterações que não precisam ser
-   portadas de volta (backported) para kernels estáveis, ou seja, quando abordar um
-   problema recém-introduzido que afeta apenas a árvore tip ou o head atual da linha principal (mainline). Estas tags
-   são úteis para identificar o commit original e são muito mais valiosas
-   do que mencionar de forma proeminente o commit que introduziu um problema no
-   próprio texto do changelog, porque elas podem ser automaticamente
-   extraídas.
+   portadas de volta (backported) para kernels estáveis, ou seja, quando abordar
+   um problema recém-introduzido que afeta apenas a árvore tip ou o head atual
+   da linha principal (mainline). Estas tags são úteis para identificar o commit
+   original e são muito mais valiosas do que mencionar de forma proeminente o
+   commit que introduziu um problema no próprio texto do changelog, porque elas
+   podem ser automaticamente extraídas.
 
    O exemplo a seguir ilustra a diferença::
 
@@ -324,11 +328,11 @@ seguinte esquema de ordenação de tags:
  - Signed-off-by: ``Patch handler <handler@mail>``
 
    SOBs após o SOB do autor são de pessoas que lidam e transportam
-   o patch, mas não estiveram envolvidas no desenvolvimento. As cadeias de SOB devem
-   refletir a rota **real** que um patch tomou conforme foi propagado para nós,
-   com a primeira entrada de SOB sinalizando a autoria principal de um único
-   autor. Acks devem ser dados como linhas Acked-by e aprovações de revisão
-   como linhas Reviewed-by.
+   o patch, mas não estiveram envolvidas no desenvolvimento. As cadeias de SOB
+   devem refletir a rota **real** que um patch tomou conforme foi propagado para
+   nós, com a primeira entrada de SOB sinalizando a autoria principal de um
+   único autor. Acks devem ser dados como linhas Acked-by e aprovações de
+   revisão como linhas Reviewed-by.
 
    Se o manipulador fez modificações no patch ou no changelog, então
    isso deve ser mencionado **após** o texto do changelog e **acima**
@@ -343,19 +347,19 @@ seguinte esquema de ordenação de tags:
    Observe as duas novas linhas vazias que separam o texto do changelog e as
    tags de commit daquele aviso.
 
-   Se um patch for enviado para a lista de discussão por um manipulador, então o autor tem
-   que ser notado na primeira linha do changelog com::
+   Se um patch for enviado para a lista de discussão por um manipulador, então o
+   autor tem que ser notado na primeira linha do changelog com::
 
      From: Author <author@mail>
 
      O texto do changelog começa aqui....
 
    assim a autoria é preservada. A linha 'From:' tem que ser seguida
-   por uma nova linha vazia. Se essa linha 'From:' estiver faltando, então o patch
-   seria atribuído à pessoa que o enviou (transportou, manipulou).
-   A linha 'From:' é automaticamente removida quando o patch é aplicado
-   e não aparece no changelog final do git. Ela meramente afeta
-   a informação de autoria do commit resultante do Git.
+   por uma nova linha vazia. Se essa linha 'From:' estiver faltando, então o
+   patch seria atribuído à pessoa que o enviou (transportou, manipulou). A linha
+   'From:' é automaticamente removida quando o patch é aplicado e não aparece no
+   changelog final do git. Ela meramente afeta a informação de autoria do commit
+   resultante do Git.
 
  - Tested-by: ``Tester <tester@mail>``
 
@@ -365,21 +369,22 @@ seguinte esquema de ordenação de tags:
 
  - Cc: ``cc-ed-person <person@mail>``
 
-   Se o patch deve ser portado para stable, então por favor adicione uma tag '``Cc:
-   stable@vger.kernel.org``', mas não coloque em Cc o stable ao enviar o seu
-   e-mail.
+   Se o patch deve ser portado para stable, então por favor adicione uma tag
+   '``Cc: stable@vger.kernel.org``', mas não coloque em Cc o stable ao enviar o
+   seu e-mail.
 
  - Link: ``https://link/to/information``
 
-   Para se referir a um e-mail postado nas listas de discussão do kernel, por favor
-   use o URL de redirecionamento lore.kernel.org::
+   Para se referir a um e-mail postado nas listas de discussão do kernel, por
+   favor use o URL de redirecionamento lore.kernel.org::
 
      Link: https://lore.kernel.org/email-message-id@here
 
-   Esta URL deve ser usada ao se referir a tópicos de lista de discussão relevantes,
-   conjuntos de patches relacionados, ou outras threads de discussão notáveis.
-   Uma maneira conveniente de associar os trailers ``Link:`` com a mensagem de commit
-   é usar a notação de colchetes semelhante ao markdown, por exemplo::
+   Esta URL deve ser usada ao se referir a tópicos de lista de discussão
+   relevantes, conjuntos de patches relacionados, ou outras threads de discussão
+   notáveis. Uma maneira conveniente de associar os trailers ``Link:`` com a
+   mensagem de commit é usar a notação de colchetes semelhante ao markdown, por
+   exemplo::
 
      A similar approach was attempted before as part of a different
      effort [1], but the initial implementation caused too many
@@ -404,15 +409,14 @@ elas apenas complicam a extração automatizada de tags.
 Links para documentação
 ^^^^^^^^^^^^^^^^^^^^^^^
 
-Fornecer links para a documentação no changelog é uma grande ajuda para depuração e
-análise posteriores. Infelizmente, os URLs costumam quebrar muito rapidamente
-porque as empresas reestruturam seus sites frequentemente. Exceções não 'voláteis'
-incluem o Intel SDM e o AMD APM.
+Fornecer links para a documentação no changelog é uma grande ajuda para
+depuração e análise posteriores. Infelizmente, os URLs costumam quebrar muito
+rapidamente porque as empresas reestruturam seus sites frequentemente. Exceções
+não 'voláteis' incluem o Intel SDM e o AMD APM.
 
-Portanto, para documentos 'voláteis', por favor crie uma entrada no bugzilla do kernel
-https://bugzilla.kernel.org e anexe uma cópia desses documentos
-à entrada do bugzilla. Finalmente, forneça o URL da entrada do bugzilla no
-changelog.
+Portanto, para documentos 'voláteis', por favor crie uma entrada no bugzilla do
+kernel https://bugzilla.kernel.org e anexe uma cópia desses documentos à entrada
+do bugzilla. Finalmente, forneça o URL da entrada do bugzilla no changelog.
 
 Reenvio de patch ou lembretes
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
@@ -422,53 +426,54 @@ Veja :ref:`pt_BR_resend_reminders`.
 Janela de merge
 ^^^^^^^^^^^^^^^
 
-Por favor, não espere que os patches sejam revisados ou mesclados pelos mantenedores da árvore tip
-em torno ou durante a janela de merge. As árvores ficam fechadas
-para todos, exceto correções urgentes, durante esse tempo. Elas reabrem assim que a janela de merge
-fecha e um novo kernel -rc1 é lançado.
+Por favor, não espere que os patches sejam revisados ou mesclados pelos
+mantenedores da árvore tip em torno ou durante a janela de merge. As árvores
+ficam fechadas para todos, exceto correções urgentes, durante esse tempo. Elas
+reabrem assim que a janela de merge fecha e um novo kernel -rc1 é lançado.
 
-Grandes séries devem ser enviadas em estado mesclável (mergeable state) *pelo* *menos* uma semana
-antes da janela de merge abrir. Exceções são feitas para correções de bugs e
-*às vezes* para pequenos drivers independentes para novos hardwares ou patches minimamente
-invasivos para ativação de hardware.
+Grandes séries devem ser enviadas em estado mesclável (mergeable state) *pelo*
+*menos* uma semana antes da janela de merge abrir. Exceções são feitas para
+correções de bugs e *às vezes* para pequenos drivers independentes para novos
+hardwares ou patches minimamente invasivos para ativação de hardware.
 
 Durante a janela de merge, os mantenedores se concentram em seguir as
-alterações upstream, corrigir problemas resultantes da janela de merge, coletar correções de bugs, e
-se permitir um respiro. Por favor, respeite isso.
+alterações upstream, corrigir problemas resultantes da janela de merge, coletar
+correções de bugs, e se permitir um respiro. Por favor, respeite isso.
 
-Os chamados branches _urgent_ serão mesclados na linha principal (mainline) durante a
-fase de estabilização de cada versão.
+Os chamados branches _urgent_ serão mesclados na linha principal (mainline)
+durante a fase de estabilização de cada versão.
 
 
 Git
 ^^^
 
-Os mantenedores da árvore tip aceitam pull requests do git de mantenedores que fornecem
-alterações de subsistema para agregação na árvore tip.
+Os mantenedores da árvore tip aceitam pull requests do git de mantenedores que
+fornecem alterações de subsistema para agregação na árvore tip.
 
 Pull requests para novos envios de patches normalmente não são aceitos e não
-substituem o envio adequado de patch para a lista de discussão. O principal motivo para
-isso é que o fluxo de trabalho de revisão é baseado em e-mail.
+substituem o envio adequado de patch para a lista de discussão. O principal
+motivo para isso é que o fluxo de trabalho de revisão é baseado em e-mail.
 
 Se você enviar uma série maior de patches, é útil fornecer um branch git
 em um repositório privado que permita que pessoas interessadas façam pull da
-série facilmente para testes. A maneira usual de oferecer isso é uma URL do git na carta de apresentação (cover letter)
-da série de patches.
+série facilmente para testes. A maneira usual de oferecer isso é uma URL do git
+na carta de apresentação (cover letter) da série de patches.
 
 Testes
 ^^^^^^
 
-O código deve ser testado antes de ser enviado para os mantenedores da árvore tip. Qualquer coisa
-além de alterações menores deve ser construída, inicializada e testada com
-opções abrangentes (e pesadas) de depuração do kernel ativadas.
+O código deve ser testado antes de ser enviado para os mantenedores da árvore
+tip. Qualquer coisa além de alterações menores deve ser construída, inicializada
+e testada com opções abrangentes (e pesadas) de depuração do kernel ativadas.
 
-Essas opções de depuração podem ser encontradas em kernel/configs/x86_debug.config
-e podem ser adicionadas a uma configuração de kernel existente executando:
+Essas opções de depuração podem ser encontradas em
+kernel/configs/x86_debug.config e podem ser adicionadas a uma configuração de
+kernel existente executando:
 
 	make x86_debug.config
 
-Algumas dessas opções são específicas do x86 e podem ser deixadas de fora ao testar
-em outras arquiteturas.
+Algumas dessas opções são específicas do x86 e podem ser deixadas de fora ao
+testar em outras arquiteturas.
 
 .. _pt_BR_maintainer-tip-coding-style:
 
@@ -495,8 +500,9 @@ Comentários de várias linhas::
 
 Sem comentários no fim da linha (veja abaixo):
 
-  Por favor, abstenha-se de usar comentários no fim da linha. Comentários no fim da linha atrapalham o
-  fluxo de leitura em quase todos os contextos, mas especialmente em código::
+  Por favor, abstenha-se de usar comentários no fim da linha. Comentários no fim
+  da linha atrapalham o fluxo de leitura em quase todos os contextos, mas
+  especialmente em código::
 
 	if (somecondition_is_true) /* Não coloque um comentário aqui */
 		dostuff(); /* Nem aqui */
@@ -514,12 +520,13 @@ Sem comentários no fim da linha (veja abaixo):
 	/* Esta inicialização mágica precisa de um comentário. Talvez não? */
 	seed = MAGIC_CONSTANT;
 
-  Use o estilo C++, comentários no fim da linha ao documentar structs em headers para
-  alcançar um layout mais compacto e melhor legibilidade::
+  Use o estilo C++, comentários no fim da linha ao documentar structs em headers
+  para alcançar um layout mais compacto e melhor legibilidade::
 
         // eax
-        u32     x2apic_shift    :  5, // Número de bits para deslocar o ID APIC para a direita
-                                      // para o ID de topologia no próximo nível
+        u32     x2apic_shift    :  5, // Número de bits para deslocar o
+                                      // ID APIC para a direita para o ID
+                                      // de topologia no próximo nível
                                 : 27; // Reservado
         // ebx
         u32     num_processors  : 16, // Número de processadores no nível atual
@@ -529,8 +536,8 @@ Sem comentários no fim da linha (veja abaixo):
 
 	/* eax */
 	        /*
-	         * Número de bits para deslocar o ID APIC para a direita para o ID de topologia
-	         * no próximo nível
+	         * Número de bits para deslocar o ID APIC
+	         * para a direita para o ID de topologia no próximo nível
 	         */
          u32     x2apic_shift    :  5,
 		 /* Reservado */
@@ -556,8 +563,8 @@ Comente as coisas importantes:
 		things;
 	}
 
-  Em vez disso, os comentários devem explicar os detalhes não óbvios e documentar
-  as restrições::
+  Em vez disso, os comentários devem explicar os detalhes não óbvios e
+  documentar as restrições::
 
 	if (refcount_dec_and_test(&p->refcnt)) {
 		/*
@@ -592,9 +599,9 @@ Comentários de documentação de função:
 
   Isto se aplica especialmente a funções visíveis globalmente e funções
   inline em arquivos de cabeçalho públicos. Pode ser um exagero usar o formato
-  kernel-doc para cada função (estática) que precisa de uma pequena explicação. O
-  uso de nomes de funções descritivos frequentemente substitui esses pequenos comentários.
-  Aplique o bom senso como sempre.
+  kernel-doc para cada função (estática) que precisa de uma pequena explicação.
+  O uso de nomes de funções descritivos frequentemente substitui esses pequenos
+  comentários. Aplique o bom senso como sempre.
 
 
 Documentando requisitos de locking
@@ -680,7 +687,8 @@ linha. Não há sentido em desperdiçar espaço na tela::
 
 	unsigned long a, b, c, d;
 
-Por favor, evite também introduzir divisões de linha em declarações de variáveis::
+Por favor, evite também introduzir divisões de linha em declarações de
+variáveis::
 
 	struct long_struct_name *descriptive_name = container_of(bar,
 						      struct long_struct_name,
@@ -699,9 +707,9 @@ declarações::
 Tipos de variáveis
 ^^^^^^^^^^^^^^^^^^
 
-Por favor use os tipos u8, u16, u32, u64 adequados para variáveis que são destinadas
-a descrever hardware ou são usadas como argumentos para funções que acessam
-hardware. Estes tipos definem claramente a largura em bits e evitam
+Por favor use os tipos u8, u16, u32, u64 adequados para variáveis que são
+destinadas a descrever hardware ou são usadas como argumentos para funções que
+acessam hardware. Estes tipos definem claramente a largura em bits e evitam
 truncamento, expansão e confusão entre 32/64 bits.
 
 u64 também é recomendado em código que se tornaria ambíguo para kernels
@@ -734,19 +742,22 @@ tabular::
 	};
 
 Por favor, evite documentar os membros da struct dentro da declaração, pois
-isso frequentemente resulta em comentários formatados de maneira estranha e os membros da struct
-ficam ofuscados::
+isso frequentemente resulta em comentários formatados de maneira estranha e os
+membros da struct ficam ofuscados::
 
 	struct bar_order {
 		unsigned int	guest_id; /* ID único do convidado */
 		int		ordered_item;
-		/* Ponteiro para uma instância de menu que contém todas as bebidas */
+		/*
+		 * Ponteiro para uma instância de menu que contém todas
+		 * as bebidas
+		 */
 		struct menu	*menu;
 	};
 
-Em vez disso, por favor considere usar o formato kernel-doc em um comentário precedendo
-a declaração da struct, que é mais fácil de ler e tem a vantagem adicional
-de incluir a informação na documentação do kernel, por exemplo, da
+Em vez disso, por favor considere usar o formato kernel-doc em um comentário
+precedendo a declaração da struct, que é mais fácil de ler e tem a vantagem
+adicional de incluir a informação na documentação do kernel, por exemplo, da
 seguinte forma::
 
 
@@ -768,8 +779,8 @@ seguinte forma::
 		struct menu	*menu;
 	};
 
-Inicializadores de struct estáticos devem usar inicializadores C99 e também devem ser
-alinhados de forma tabular::
+Inicializadores de struct estáticos devem usar inicializadores C99 e também
+devem ser alinhados de forma tabular::
 
 	static struct foo statfoo = {
 		.a		= 0,
@@ -785,12 +796,12 @@ patches futuros ligeiramente mais fáceis de ler.
 Quebras de linha
 ^^^^^^^^^^^^^^^^
 
-Restringir o comprimento da linha a 80 caracteres torna código profundamente indentado difícil de
-ler. Considere dividir o código em funções auxiliares para evitar quebra de
-linha excessiva.
+Restringir o comprimento da linha a 80 caracteres torna código profundamente
+indentado difícil de ler. Considere dividir o código em funções auxiliares para
+evitar quebra de linha excessiva.
 
-A regra de 80 caracteres não é uma regra estrita, então por favor use bom senso ao
-quebrar linhas. Especialmente strings de formato nunca devem ser divididas.
+A regra de 80 caracteres não é uma regra estrita, então por favor use bom senso
+ao quebrar linhas. Especialmente strings de formato nunca devem ser divididas.
 
 Ao dividir declarações de funções ou chamadas de funções, então por favor alinhe
 o primeiro argumento na segunda linha com o primeiro argumento na primeira
@@ -810,23 +821,24 @@ Namespaces
 
 Namespaces de funções/variáveis melhoram a legibilidade e permitem
 grepping fácil. Estes namespaces são prefixos de string para nomes
-de funções e variáveis visíveis globalmente, incluindo inlines. Estes prefixos devem
-combinar o subsistema e o nome do componente como 'x86_comp\_',
-'sched\_', 'irq\_', e 'mutex\_'.
+de funções e variáveis visíveis globalmente, incluindo inlines. Estes prefixos
+devem combinar o subsistema e o nome do componente como 'x86_comp\_', 'sched\_',
+'irq\_', e 'mutex\_'.
 
-Isso também inclui funções estáticas de escopo de arquivo que são imediatamente colocadas
-em templates de driver visíveis globalmente - é útil que esses símbolos
-também carreguem um bom prefixo, para legibilidade do backtrace.
+Isso também inclui funções estáticas de escopo de arquivo que são imediatamente
+colocadas em templates de driver visíveis globalmente - é útil que esses
+símbolos também carreguem um bom prefixo, para legibilidade do backtrace.
 
 Prefixos de namespace podem ser omitidos para funções e variáveis
-estáticas locais. Funções verdadeiramente locais, chamadas apenas por outras funções locais,
-podem ter nomes descritivos mais curtos - nossa preocupação principal é a facilidade de grepping
-e a legibilidade do backtrace.
+estáticas locais. Funções verdadeiramente locais, chamadas apenas por outras
+funções locais, podem ter nomes descritivos mais curtos - nossa preocupação
+principal é a facilidade de grepping e a legibilidade do backtrace.
 
 Por favor note que os prefixos 'xxx_vendor\_' e 'vendor_xxx\_' não são
 úteis para funções estáticas em arquivos específicos de fornecedores. Afinal,
 já está claro que o código é específico do fornecedor. Além disso, nomes
-de fornecedores devem ser apenas para funcionalidades verdadeiramente específicas de fornecedores.
+de fornecedores devem ser apenas para funcionalidades verdadeiramente
+específicas de fornecedores.
 
 Como sempre, aplique o bom senso e vise a consistência e a legibilidade.
 
@@ -838,10 +850,11 @@ A árvore tip é monitorada por um bot por novos commits. O bot envia um email
 para cada novo commit para uma lista de discussão dedicada
 (``linux-tip-commits@vger.kernel.org``) e coloca em Cc todas as pessoas que são
 mencionadas em uma das tags de commit. Ele usa o ID da mensagem de email da
-tag Link no final da lista de tags para definir o cabeçalho de email In-Reply-To para que
-a mensagem seja encadeada corretamente com o email de submissão do patch.
+tag Link no final da lista de tags para definir o cabeçalho de email In-Reply-To
+para que a mensagem seja encadeada corretamente com o email de submissão do
+patch.
 
 Os mantenedores e submantenedores tip tentam responder ao remetente
-ao fazer o merge de um patch, mas às vezes eles esquecem ou isso não se encaixa no
-fluxo de trabalho do momento. Embora a mensagem do bot seja puramente mecânica, ela
-também implica em um 'Obrigado! Aplicado.'.
+ao fazer o merge de um patch, mas às vezes eles esquecem ou isso não se encaixa
+no fluxo de trabalho do momento. Embora a mensagem do bot seja puramente
+mecânica, ela também implica em um 'Obrigado! Aplicado.'.
diff --git a/Documentation/translations/pt_BR/process/management-style.rst b/Documentation/translations/pt_BR/process/management-style.rst
index cd12ddca5..a4c2bedef 100644
--- a/Documentation/translations/pt_BR/process/management-style.rst
+++ b/Documentation/translations/pt_BR/process/management-style.rst
@@ -8,26 +8,27 @@ Estilo de gerenciamento do kernel Linux
 Este é um documento curto descrevendo o estilo de gerenciamento preferido (ou
 inventado, dependendo de quem você perguntar) para o kernel do Linux. Ele se
 destina a espelhar o documento
-:ref:`Documentation/translations/pt_BR/process/coding-style.rst <pt_BR_codingstyle>`
-em algum grau, e foi escrito principalmente para evitar responder [#f1]_ as
-mesmas (ou semelhantes) perguntas repetidamente.
+:ref:`Documentation/translations/pt_BR/process/coding-style.rst
+<pt_BR_codingstyle>` em algum grau, e foi escrito principalmente para evitar
+responder [#f1]_ as mesmas (ou semelhantes) perguntas repetidamente.
 
 Estilo de gerenciamento é muito pessoal e muito mais difícil de quantificar do
-que simples regras de estilo de codificação, então este documento pode ou não ter
-qualquer coisa a ver com a realidade. Começou como uma brincadeira, mas isso não
-significa que não possa ser verdade. Você terá que decidir por si mesmo.
+que simples regras de estilo de codificação, então este documento pode ou não
+ter qualquer coisa a ver com a realidade. Começou como uma brincadeira, mas isso
+não significa que não possa ser verdade. Você terá que decidir por si mesmo.
 
-A propósito, quando falamos sobre "gerente do kernel", trata-se de pessoas líderes
-técnicas, e não das pessoas que fazem gerenciamento tradicional dentro das empresas.
-Se você assina pedidos de compra ou tem alguma ideia sobre o orçamento do seu grupo,
-você quase certamente não é um gerente do kernel. Essas sugestões podem ou não se
-aplicar a você.
+A propósito, quando falamos sobre "gerente do kernel", trata-se de pessoas
+líderes técnicas, e não das pessoas que fazem gerenciamento tradicional dentro
+das empresas. Se você assina pedidos de compra ou tem alguma ideia sobre o
+orçamento do seu grupo, você quase certamente não é um gerente do kernel. Essas
+sugestões podem ou não se aplicar a você.
 
 Primeiro, eu sugeriria comprar "Os Sete Hábitos das Pessoas Altamente Eficazes"
 e NÃO lê-lo. Queime-o, é um ótimo gesto simbólico.
 
 .. [#f1] Este documento faz isso não respondendo tanto à pergunta, mas torna
-  dolorosamente óbvio para o questionador que não temos ideia de qual é a resposta.
+  dolorosamente óbvio para o questionador que não temos ideia de qual é a
+  resposta.
 
 De qualquer maneira, aqui vai:
 
@@ -37,60 +38,63 @@ De qualquer maneira, aqui vai:
 -----------
 
 Todo mundo pensa que os gerentes tomam decisões, e que a tomada de decisões é
-importante. Quanto maior e mais dolorosa a decisão, maior deve ser o gerente para
-tomá-la. Isso é muito profundo e óbvio, mas na verdade não é verdade.
+importante. Quanto maior e mais dolorosa a decisão, maior deve ser o gerente
+para tomá-la. Isso é muito profundo e óbvio, mas na verdade não é verdade.
 
 O nome do jogo é **evitar** ter que tomar uma decisão. Em particular, se alguém
-lhe disser "escolha (a) ou (b), realmente precisamos que você decida sobre isso",
-você está em apuros como gerente. As pessoas que você gerencia devem conhecer os
-detalhes melhor do que você, então se elas vierem até você para uma decisão técnica,
-você está ferrado. Você claramente não é competente para tomar essa decisão por elas.
+lhe disser "escolha (a) ou (b), realmente precisamos que você decida sobre
+isso", você está em apuros como gerente. As pessoas que você gerencia devem
+conhecer os detalhes melhor do que você, então se elas vierem até você para uma
+decisão técnica, você está ferrado. Você claramente não é competente para tomar
+essa decisão por elas.
 
 (Consequência: Se as pessoas que você gerencia não conhecem os detalhes melhor
-do que você, você também está ferrado, embora por um motivo totalmente diferente.
-Isso significa que você está no trabalho errado, e que **elas** deveriam estar
-gerenciando sua genialidade em vez disso).
+do que você, você também está ferrado, embora por um motivo totalmente
+diferente. Isso significa que você está no trabalho errado, e que **elas**
+deveriam estar gerenciando sua genialidade em vez disso).
 
 Então o nome do jogo é **evitar** decisões, pelo menos as grandes e dolorosas.
 Tomar decisões pequenas e sem consequências é bom, e faz você parecer que sabe
 o que está fazendo, então o que um gerente do kernel precisa fazer é transformar
-as grandes e dolorosas em pequenas coisas com as quais ninguém realmente se importa.
-
-Ajuda a perceber que a diferença fundamental entre uma grande decisão e uma pequena
-é se você pode consertar sua decisão depois. Qualquer decisão pode ser pequena
-garantindo sempre que, se você estiver errado (e você **vai** estar errado), você
-sempre pode desfazer o dano mais tarde voltando atrás. De repente, você demonstra
-o dobro de capacidade como gerente por tomar **duas** decisões inconsequentes
-- a errada **e** a certa.
-
-E as pessoas verão isso como verdadeira liderança (*cof cof* besteira *cof cof*).
-
-Portanto a chave para evitar grandes decisões torna-se apenas evitar fazer coisas
-que não podem ser desfeitas. Não se deixe encurralar em um canto do qual você não
-possa escapar. Um rato encurralado pode ser perigoso - um gerente encurralado é
-apenas lamentável.
-
-Como ninguém seria estúpido o suficiente para realmente deixar um gerente do kernel
-ter uma enorme responsabilidade fiscal **de qualquer maneira**, é geralmente
-bastante fácil voltar atrás. Como você não vai ser capaz de desperdiçar enormes
-quantidades de dinheiro que você pode não ser capaz de reembolsar, a única coisa que
-você pode voltar atrás é uma decisão técnica, e lá o retrocesso é muito fácil:
-apenas diga a todos que você era um imbecil incompetente, peça desculpas e desfaça
-todo o trabalho inútil em que você fez as pessoas trabalharem no último ano.
-De repente, a decisão que você tomou há um ano não era uma grande decisão afinal,
-já que poderia ser facilmente desfeita.
+as grandes e dolorosas em pequenas coisas com as quais ninguém realmente se
+importa.
+
+Ajuda a perceber que a diferença fundamental entre uma grande decisão e uma
+pequena é se você pode consertar sua decisão depois. Qualquer decisão pode ser
+pequena garantindo sempre que, se você estiver errado (e você **vai** estar
+errado), você sempre pode desfazer o dano mais tarde voltando atrás. De repente,
+você demonstra o dobro de capacidade como gerente por tomar **duas** decisões
+inconsequentes - a errada **e** a certa.
+
+E as pessoas verão isso como verdadeira liderança (*cof cof* besteira *cof
+cof*).
+
+Portanto a chave para evitar grandes decisões torna-se apenas evitar fazer
+coisas que não podem ser desfeitas. Não se deixe encurralar em um canto do qual
+você não possa escapar. Um rato encurralado pode ser perigoso - um gerente
+encurralado é apenas lamentável.
+
+Como ninguém seria estúpido o suficiente para realmente deixar um gerente do
+kernel ter uma enorme responsabilidade fiscal **de qualquer maneira**, é
+geralmente bastante fácil voltar atrás. Como você não vai ser capaz de
+desperdiçar enormes quantidades de dinheiro que você pode não ser capaz de
+reembolsar, a única coisa que você pode voltar atrás é uma decisão técnica, e lá
+o retrocesso é muito fácil: apenas diga a todos que você era um imbecil
+incompetente, peça desculpas e desfaça todo o trabalho inútil em que você fez as
+pessoas trabalharem no último ano. De repente, a decisão que você tomou há um
+ano não era uma grande decisão afinal, já que poderia ser facilmente desfeita.
 
 Acontece que algumas pessoas têm problemas com essa abordagem, por dois motivos:
 
- - admitir que você foi um idiota é mais difícil do que parece. Todos nós gostamos
-   de manter as aparências, e sair em público para dizer que você estava errado
-   às vezes é muito difícil mesmo.
+ - admitir que você foi um idiota é mais difícil do que parece. Todos nós
+   gostamos de manter as aparências, e sair em público para dizer que você
+   estava errado às vezes é muito difícil mesmo.
  - ter alguém falando que o que você trabalhou no último ano não valeu a pena
    depois de tudo pode ser difícil para os pobres engenheiros humildes também,
    e enquanto o **trabalho** real foi fácil de desfazer apenas excluindo-o, você
    pode ter perdido irrevogavelmente a confiança desse engenheiro. E lembre-se:
-   "irrevogável" era o que tentamos evitar em primeiro lugar, e sua decisão acabou
-   sendo uma grande decisão afinal.
+   "irrevogável" era o que tentamos evitar em primeiro lugar, e sua decisão
+   acabou sendo uma grande decisão afinal.
 
 Felizmente, ambas essas razões podem ser mitigadas efetivamente apenas admitindo
 de antemão que você não tem a menor ideia, e dizendo às pessoas antes do fato
@@ -104,40 +108,43 @@ e dizem "Ops, não de novo".
 
 Essa admissão preventiva de incompetência também pode fazer com que as pessoas
 que realmente fazem o trabalho também pensem duas vezes sobre se vale a pena ou
-não. Afinal, se **elas** não têm certeza se é uma boa ideia, você com certeza não
-deve encorajá-las prometendo que o que elas trabalham será incluído. Faça com que
-elas pelo menos pensem duas vezes antes de embarcar em um grande empreendimento.
+não. Afinal, se **elas** não têm certeza se é uma boa ideia, você com certeza
+não deve encorajá-las prometendo que o que elas trabalham será incluído. Faça
+com que elas pelo menos pensem duas vezes antes de embarcar em um grande
+empreendimento.
 
 Lembre-se: eles devem saber mais sobre os detalhes do que você, e geralmente já
 pensam que têm a resposta para tudo. A melhor coisa que você pode fazer como
 gerente é não incutir confiança, mas sim uma dose saudável de pensamento crítico
 sobre o que eles fazem.
 
-A propósito, um outro jeito de evitar uma decisão é simplesmente choramingar "não
-podemos fazer os dois?" e parecer patético. Confie em mim, funciona. Se não estiver
-claro qual abordagem é melhor, eles eventualmente descobrirão. A resposta pode
-acabar sendo que ambas as equipes ficam tão frustradas com a situação que apenas
-desistem.
+A propósito, um outro jeito de evitar uma decisão é simplesmente choramingar
+"não podemos fazer os dois?" e parecer patético. Confie em mim, funciona. Se não
+estiver claro qual abordagem é melhor, eles eventualmente descobrirão. A
+resposta pode acabar sendo que ambas as equipes ficam tão frustradas com a
+situação que apenas desistem.
 
-Isso pode soar como uma falha, mas geralmente é um sinal de que havia algo errado
-com ambos os projetos, e a razão pela qual as pessoas envolvidas não conseguiram
-decidir foi que ambas estavam erradas. Você acaba saindo por cima, e evitou mais
-uma decisão que poderia ter estragado.
+Isso pode soar como uma falha, mas geralmente é um sinal de que havia algo
+errado com ambos os projetos, e a razão pela qual as pessoas envolvidas não
+conseguiram decidir foi que ambas estavam erradas. Você acaba saindo por cima, e
+evitou mais uma decisão que poderia ter estragado.
 
 2) Pessoas
 ----------
 
-A maioria das pessoas é idiota, e ser um gerente significa que você terá que lidar
-com isso, e talvez mais importante, que **elas** terão que lidar com **você**.
+A maioria das pessoas é idiota, e ser um gerente significa que você terá que
+lidar com isso, e talvez mais importante, que **elas** terão que lidar com
+**você**.
 
 Aconteceu que enquanto é fácil desfazer erros técnicos, não é tão fácil desfazer
-distúrbios de personalidade. Você só tem que conviver com os deles - e com os seus.
+distúrbios de personalidade. Você só tem que conviver com os deles - e com os
+seus.
 
-Entretanto, para se preparar como gerente do kernel, é melhor lembrar de não queimar
-nenhuma ponte, bombardear nenhum vilarejo inocente ou alienar muitos desenvolvedores
-do kernel. Acontece que alienar pessoas é bastante fácil, e reverter esse afastamento
-é difícil. Assim, "alienar" cai imediatamente sob o título de "não reversível",
-e se torna um não-não de acordo com :ref:`decisoes`.
+Entretanto, para se preparar como gerente do kernel, é melhor lembrar de não
+queimar nenhuma ponte, bombardear nenhum vilarejo inocente ou alienar muitos
+desenvolvedores do kernel. Acontece que alienar pessoas é bastante fácil, e
+reverter esse afastamento é difícil. Assim, "alienar" cai imediatamente sob o
+título de "não reversível", e se torna um não-não de acordo com :ref:`decisoes`.
 
 Existem apenas algumas regras simples aqui:
 
@@ -149,14 +156,15 @@ um imbecil" de milhões de maneiras diferentes [#f2]_, às vezes sem nem percebe
 e quase sempre com uma convicção ardente de que você está certo.
 
 E quanto mais convencido você estiver de que está certo (e vamos encarar, você
-pode chamar praticamente **qualquer pessoa** de imbecil, e muitas vezes você **vai**
-estar certo), mais difícil acaba sendo se desculpar depois.
+pode chamar praticamente **qualquer pessoa** de imbecil, e muitas vezes você
+**vai** estar certo), mais difícil acaba sendo se desculpar depois.
 
 Para resolver esse problema, você realmente só tem duas opções:
 
  - fique muito bom em pedir desculpas
- - espalhe o "amor" de forma tão uniforme que ninguém realmente acabe se sentindo
-   injustamente alvo. Torne-o inventivo o suficiente, e eles podem até se divertir.
+ - espalhe o "amor" de forma tão uniforme que ninguém realmente acabe se
+   sentindo injustamente alvo. Torne-o inventivo o suficiente, e eles podem até
+   se divertir.
 
 A opção de ser infalivelmente educado realmente não existe. Ninguém confiará em
 alguém que está claramente escondendo seu verdadeiro caráter.
@@ -169,12 +177,12 @@ alguém que está claramente escondendo seu verdadeiro caráter.
 3) Pessoas II - o tipo bom
 --------------------------
 
-Embora no final das contas a maioria das pessoas seja idiota, a consequência disso
-é tristemente que você também é, e que enquanto todos nós podemos nos deleitar na
-segura convicção de que somos melhores do que a pessoa média (vamos encarar, ninguém
-nunca acredita que é mediano ou abaixo da média), também devemos admitir que não
-somos a faca mais afiada por aí, e haverá outras pessoas que são menos idiotas
-do que você.
+Embora no final das contas a maioria das pessoas seja idiota, a consequência
+disso é tristemente que você também é, e que enquanto todos nós podemos nos
+deleitar na segura convicção de que somos melhores do que a pessoa média (vamos
+encarar, ninguém nunca acredita que é mediano ou abaixo da média), também
+devemos admitir que não somos a faca mais afiada por aí, e haverá outras pessoas
+que são menos idiotas do que você.
 
 Algumas pessoas reagem mal a pessoas inteligentes. Outras se aproveitam delas.
 
@@ -185,41 +193,41 @@ sobre o jogo.
 
 Então quando você encontrar alguém mais inteligente do que você, apenas siga o
 fluxo. Suas responsabilidades de gerenciamento tornam-se em grande parte dizer
-"Parece uma boa ideia - pode ir fundo", ou "Isso parece bom, mas e quanto a xxx?".
-A segunda versão, em particular, é uma ótima maneira de aprender algo novo sobre
-"xxx" ou parecer **extra** gerencial ao apontar algo que a pessoa mais inteligente
-não havia pensado. Em qualquer caso, você vence.
+"Parece uma boa ideia - pode ir fundo", ou "Isso parece bom, mas e quanto a
+xxx?". A segunda versão, em particular, é uma ótima maneira de aprender algo
+novo sobre "xxx" ou parecer **extra** gerencial ao apontar algo que a pessoa
+mais inteligente não havia pensado. Em qualquer caso, você vence.
 
 Uma coisa a se observar é perceber que a grandeza em uma área não se traduz
 necessariamente em outras áreas. Então você pode instigar as pessoas em direções
 específicas, mas vamos encarar, elas podem ser boas no que fazem e péssimas em
 tudo o mais. A boa notícia é que as pessoas tendem a naturalmente voltar para o
-que são boas, então não é como se você estivesse fazendo algo irreversível quando
-você **as** instiga em alguma direção, apenas não pressione demais.
+que são boas, então não é como se você estivesse fazendo algo irreversível
+quando você **as** instiga em alguma direção, apenas não pressione demais.
 
 4) Colocando a culpa
 --------------------
 
-As coisas vão dar errado, e as pessoas querem alguém para culpar. Pronto, a culpa
-é sua.
+As coisas vão dar errado, e as pessoas querem alguém para culpar. Pronto, a
+culpa é sua.
 
-Não é realmente tão difícil aceitar a culpa, especialmente se as pessoas perceberem
-que não foi **toda** a sua culpa. O que nos leva à melhor maneira de assumir a
-culpa: faça isso por outra pessoa. Você se sentirá bem por assumir a culpa, eles
-se sentirão bem por não serem culpados, e a pessoa que perdeu toda a coleção de
-pornografia de 36 GB por causa da sua incompetência vai admitir relutantemente que
-pelo menos você não tentou se esquivar disso.
+Não é realmente tão difícil aceitar a culpa, especialmente se as pessoas
+perceberem que não foi **toda** a sua culpa. O que nos leva à melhor maneira de
+assumir a culpa: faça isso por outra pessoa. Você se sentirá bem por assumir a
+culpa, eles se sentirão bem por não serem culpados, e a pessoa que perdeu toda a
+coleção de pornografia de 36 GB por causa da sua incompetência vai admitir
+relutantemente que pelo menos você não tentou se esquivar disso.
 
-Então faça o desenvolvedor que realmente estragou (se você conseguir encontrá-lo)
-saber **em particular** que ele estragou. Não apenas para que ele possa evitar isso
-no futuro, mas para que ele saiba que lhe deve uma. E, talvez ainda mais importante,
-ele provavelmente é a pessoa que pode consertar. Porque, vamos encarar, com certeza
-não é você.
+Então faça o desenvolvedor que realmente estragou (se você conseguir
+encontrá-lo) saber **em particular** que ele estragou. Não apenas para que ele
+possa evitar isso no futuro, mas para que ele saiba que lhe deve uma. E, talvez
+ainda mais importante, ele provavelmente é a pessoa que pode consertar. Porque,
+vamos encarar, com certeza não é você.
 
-Levar a culpa também é o motivo pelo qual você se torna gerente em primeiro lugar.
-É parte do que faz as pessoas confiarem em você, e permite a você a glória potencial,
-porque você é quem pode dizer "Eu estraguei". E se você seguiu as regras anteriores,
-você será muito bom em dizer isso agora.
+Levar a culpa também é o motivo pelo qual você se torna gerente em primeiro
+lugar. É parte do que faz as pessoas confiarem em você, e permite a você a
+glória potencial, porque você é quem pode dizer "Eu estraguei". E se você seguiu
+as regras anteriores, você será muito bom em dizer isso agora.
 
 5) Coisas para evitar
 ---------------------
@@ -229,10 +237,11 @@ isso é ser chamado de "idiota" com uma voz moralista. O primeiro você pode se
 desculpar, o segundo você realmente não terá a chance. Eles provavelmente não
 estarão mais ouvindo, mesmo que você faça um bom trabalho de outra forma.
 
-Todos nós pensamos que somos melhores do que qualquer outra pessoa, o que significa
-que quando alguém posa de superior, isso **realmente** nos irrita. Você pode ser moral
-e intelectualmente superior a todos ao seu redor, mas não tente tornar isso muito
-óbvio, a menos que você realmente **pretenda** irritar alguém [#f3]_.
+Todos nós pensamos que somos melhores do que qualquer outra pessoa, o que
+significa que quando alguém posa de superior, isso **realmente** nos irrita.
+Você pode ser moral e intelectualmente superior a todos ao seu redor, mas não
+tente tornar isso muito óbvio, a menos que você realmente **pretenda** irritar
+alguém [#f3]_.
 
 Semelhantemente, não seja muito educado ou sutil sobre as coisas. A educação
 facilmente acaba indo longe demais e escondendo o problema, e como dizem, "Na
@@ -240,29 +249,31 @@ internet, ninguém pode ouvir você sendo sutil". Use um grande objeto contunden
 para martelar o ponto, porque você realmente não pode depender das pessoas
 entenderem o seu ponto de outra forma.
 
-Um pouco de humor pode ajudar a amortecer tanto a franqueza quanto a moralização.
-Ir além do limite a ponto de ser ridículo pode transmitir um ponto sem tornar
-doloroso para o destinatário, que apenas pensa que você está sendo bobo. Isso pode
-ajudar a superar o bloqueio mental pessoal que todos nós temos sobre críticas.
+Um pouco de humor pode ajudar a amortecer tanto a franqueza quanto a
+moralização. Ir além do limite a ponto de ser ridículo pode transmitir um ponto
+sem tornar doloroso para o destinatário, que apenas pensa que você está sendo
+bobo. Isso pode ajudar a superar o bloqueio mental pessoal que todos nós temos
+sobre críticas.
 
-.. [#f3] Dica: grupos de discussão na internet que não estão diretamente relacionados
-  ao seu trabalho são ótimas maneiras de descarregar suas frustrações nos outros.
-  Escreva posts insultuosos com sarcasmo apenas para entrar em uma boa discussão
-  de vez em quando, e você se sentirá aliviado. Só não faça sujeira muito perto
-  de casa (ou seja, não crie problemas onde isso possa afetar sua vida pessoal).
+.. [#f3] Dica: grupos de discussão na internet que não estão diretamente
+  relacionados ao seu trabalho são ótimas maneiras de descarregar suas
+  frustrações nos outros. Escreva posts insultuosos com sarcasmo apenas para
+  entrar em uma boa discussão de vez em quando, e você se sentirá aliviado. Só
+  não faça sujeira muito perto de casa (ou seja, não crie problemas onde isso
+  possa afetar sua vida pessoal).
 
 6) Por que eu?
 --------------
 
-Já que a sua maior responsabilidade parece ser assumir a culpa pelos erros de outras
-pessoas, e tornar dolorosamente óbvio para todos os outros que você é incompetente,
-a pergunta óbvia se torna: por que fazer isso em primeiro lugar?
+Já que a sua maior responsabilidade parece ser assumir a culpa pelos erros de
+outras pessoas, e tornar dolorosamente óbvio para todos os outros que você é
+incompetente, a pergunta óbvia se torna: por que fazer isso em primeiro lugar?
 
-Primeiramente, embora você possa ou não receber adolescentes gritando (meninas ou
-meninos, não vamos ser preconceituosos ou sexistas aqui) batendo na porta do seu
-camarim, você **vai** receber uma imensa sensação de realização pessoal por estar
-"no comando". Não importa o fato de que você realmente está liderando tentando
-acompanhar todos os outros e correndo atrás deles o mais rápido que puder. Todos
-ainda vão pensar que você é a pessoa no comando.
+Primeiramente, embora você possa ou não receber adolescentes gritando (meninas
+ou meninos, não vamos ser preconceituosos ou sexistas aqui) batendo na porta do
+seu camarim, você **vai** receber uma imensa sensação de realização pessoal por
+estar "no comando". Não importa o fato de que você realmente está liderando
+tentando acompanhar todos os outros e correndo atrás deles o mais rápido que
+puder. Todos ainda vão pensar que você é a pessoa no comando.
 
 É um ótimo trabalho se você conseguir aguentar.
diff --git a/Documentation/translations/pt_BR/process/submitting-patches.rst b/Documentation/translations/pt_BR/process/submitting-patches.rst
index 4d1e75935..218a316f7 100644
--- a/Documentation/translations/pt_BR/process/submitting-patches.rst
+++ b/Documentation/translations/pt_BR/process/submitting-patches.rst
@@ -12,11 +12,11 @@ que podem aumentar muito as chances de sua mudança ser aceita.
 
 Este documento contém um grande número de sugestões em um formato relativamente
 conciso. Para informações detalhadas sobre como funciona o processo de
-desenvolvimento do kernel, consulte Documentation/process/development-process.rst.
-Além disso, leia Documentation/process/submit-checklist.rst
-para uma lista de itens a serem verificados antes de enviar o código.
-Para patches de binding de device tree, leia
-Documentation/devicetree/bindings/submitting-patches.rst.
+desenvolvimento do kernel, consulte
+Documentation/process/development-process.rst. Além disso, leia
+Documentation/process/submit-checklist.rst para uma lista de itens a serem
+verificados antes de enviar o código. Para patches de binding de device tree,
+leia Documentation/devicetree/bindings/submitting-patches.rst.
 
 Esta documentação assume que você está usando o ``git`` para preparar seus
 patches. Se você não está familiarizado com o ``git``, é muito recomendado que
@@ -110,16 +110,16 @@ Exemplo::
 	platform_set_drvdata(), but left the variable "dev" unused,
 	delete it.
 
-Você também deve ter a certeza de usar pelo menos os primeiros doze caracteres do
-ID SHA-1. O repositório do kernel possui um número *muito* grande de objetos, o que torna as
-colisões com IDs mais curtos uma possibilidade real. Tenha em mente que, mesmo que
-não haja colisão com o seu ID de seis caracteres agora, essa condição pode
-mudar daqui a cinco anos.
+Você também deve ter a certeza de usar pelo menos os primeiros doze caracteres
+do ID SHA-1. O repositório do kernel possui um número *muito* grande de objetos,
+o que torna as colisões com IDs mais curtos uma possibilidade real. Tenha em
+mente que, mesmo que não haja colisão com o seu ID de seis caracteres agora,
+essa condição pode mudar daqui a cinco anos.
 
-Se discussões relacionadas ou qualquer outra informação de contexto por trás da mudança
-puderem ser encontradas na web, adicione tags 'Link:' apontando para isso. Se o patch é o
-resultado de algumas discussões anteriores na lista de e-mails ou algo documentado na
-web, aponte para ele.
+Se discussões relacionadas ou qualquer outra informação de contexto por trás da
+mudança puderem ser encontradas na web, adicione tags 'Link:' apontando para
+isso. Se o patch é o resultado de algumas discussões anteriores na lista de
+e-mails ou algo documentado na web, aponte para ele.
 
 Ao criar links para arquivos de listas de e-mails, de preferência use o serviço
 de arquivo de mensagens lore.kernel.org. Para criar a URL do link, use o
@@ -136,25 +136,27 @@ externos. Além de fornecer um URL para um arquivo da lista de e-mails ou bug,
 resuma os pontos relevantes da discussão que levaram ao patch conforme enviado.
 
 Caso o seu patch corrija um bug, use a tag 'Closes:' com um URL que referencie o
-relato nos arquivos da lista de e-mails ou em um rastreador público de bugs. Por exemplo::
+relato nos arquivos da lista de e-mails ou em um rastreador público de bugs. Por
+exemplo::
 
 	Closes: https://example.com/issues/1234
 
 Alguns rastreadores de bugs têm a capacidade de fechar os problemas
-automaticamente quando um commit com tal tag é aplicado. Alguns bots que monitoram as listas de
-e-mails também podem rastrear tais tags e tomar certas ações. Rastreadores de bugs
-privados e URLs inválidos são proibidos.
+automaticamente quando um commit com tal tag é aplicado. Alguns bots que
+monitoram as listas de e-mails também podem rastrear tais tags e tomar certas
+ações. Rastreadores de bugs privados e URLs inválidos são proibidos.
 
-Se o seu patch corrige um bug em um commit específico, por exemplo, você encontrou um problema usando
-``git bisect``, por favor, use a tag 'Fixes:' com pelo menos os primeiros 12
-caracteres do ID SHA-1 e o resumo de uma linha. Não divida a tag em
-várias linhas, as tags estão isentas da regra de "quebra de linha nas 75 colunas" para
-simplificar os scripts de parsing. Por exemplo::
+Se o seu patch corrige um bug em um commit específico, por exemplo, você
+encontrou um problema usando ``git bisect``, por favor, use a tag 'Fixes:' com
+pelo menos os primeiros 12 caracteres do ID SHA-1 e o resumo de uma linha. Não
+divida a tag em várias linhas, as tags estão isentas da regra de "quebra de
+linha nas 75 colunas" para simplificar os scripts de parsing. Por exemplo::
 
 	Fixes: 54a4f0239f2e ("KVM: MMU: make kvm_mmu_zap_page() return the number of pages it actually freed")
 
-As seguintes configurações do ``git config`` podem ser usadas para adicionar um formato aprimorado para
-exibir o estilo acima nos comandos ``git log`` ou ``git show``::
+As seguintes configurações do ``git config`` podem ser usadas para adicionar um
+formato aprimorado para exibir o estilo acima nos comandos ``git log`` ou ``git
+show``::
 
 	[core]
 		abbrev = 12
@@ -173,28 +175,28 @@ Separe as suas mudanças
 
 Separe cada **mudança lógica** em um patch separado.
 
-Por exemplo, se as suas alterações incluírem tanto correções de bugs quanto melhorias
-de desempenho para um único driver, separe essas alterações em dois
-ou mais patches. Se as suas alterações incluírem uma atualização de API e um novo
+Por exemplo, se as suas alterações incluírem tanto correções de bugs quanto
+melhorias de desempenho para um único driver, separe essas alterações em dois ou
+mais patches. Se as suas alterações incluírem uma atualização de API e um novo
 driver que utiliza essa nova API, separe-os em dois patches.
 
 Por outro lado, se você fizer uma única alteração em vários arquivos,
 agrupe essas alterações em um único patch. Assim, uma única mudança
 lógica está contida em um único patch.
 
-O ponto a lembrar é que cada patch deve fazer uma mudança facilmente compreendida
-que possa ser verificada pelos revisores. Cada patch deve ser justificável
-por seus próprios méritos.
+O ponto a lembrar é que cada patch deve fazer uma mudança facilmente
+compreendida que possa ser verificada pelos revisores. Cada patch deve ser
+justificável por seus próprios méritos.
 
 Se um patch depender de outro patch para que uma mudança seja
-completa, não tem problema. Simplesmente note **"this patch depends on patch X"**
-na descrição do seu patch.
+completa, não tem problema. Simplesmente note **"this patch depends on patch
+X"** na descrição do seu patch.
 
 Ao dividir a sua mudança em uma série de patches, tome um cuidado especial para
 garantir que o kernel compile e seja executado adequadamente após cada patch da
-série. Desenvolvedores que usam o ``git bisect`` para rastrear um problema podem acabar
-dividindo a sua série de patches em qualquer ponto; eles não ficarão gratos se você
-introduzir bugs no meio do processo.
+série. Desenvolvedores que usam o ``git bisect`` para rastrear um problema podem
+acabar dividindo a sua série de patches em qualquer ponto; eles não ficarão
+gratos se você introduzir bugs no meio do processo.
 
 Se você não conseguir condensar o seu conjunto de patches em um conjunto menor
 de patches, então publique, digamos, apenas uns 15 de cada vez e aguarde pela
@@ -205,11 +207,10 @@ revisão e integração.
 Verifique o estilo das suas mudanças
 ------------------------------------
 
-Verifique o seu patch quanto a violações básicas de estilo, cujos detalhes podem ser
-encontrados em Documentation/process/coding-style.rst.
-Não fazer isso simplesmente desperdiça
-o tempo dos revisores e fará com que o seu patch seja rejeitado, provavelmente
-sem sequer ser lido.
+Verifique o seu patch quanto a violações básicas de estilo, cujos detalhes podem
+ser encontrados em Documentation/process/coding-style.rst. Não fazer isso
+simplesmente desperdiça o tempo dos revisores e fará com que o seu patch seja
+rejeitado, provavelmente sem sequer ser lido.
 
 Uma exceção significativa é quando se move código de um arquivo para
 outro -- neste caso você não deve modificar o código movido no
@@ -218,10 +219,11 @@ mover o código e as suas alterações. Isso ajuda muito a revisão das
 diferenças reais e permite que as ferramentas rastreiem melhor o histórico do
 próprio código.
 
-Verifique os seus patches com o verificador de estilo de patch antes de os submeter
-(scripts/checkpatch.pl). Note, porém, que o verificador de estilo deve ser
-visto como um guia, e não como um substituto para o julgamento humano. Se o seu
-código parecer melhor com uma violação, provavelmente é melhor deixá-lo como está.
+Verifique os seus patches com o verificador de estilo de patch antes de os
+submeter (scripts/checkpatch.pl). Note, porém, que o verificador de estilo deve
+ser visto como um guia, e não como um substituto para o julgamento humano. Se o
+seu código parecer melhor com uma violação, provavelmente é melhor deixá-lo como
+está.
 
 O verificador emite relatórios em três níveis:
  - ERROR: coisas que muito provavelmente estão erradas
@@ -277,10 +279,11 @@ Você também deve ler Documentation/process/stable-kernel-rules.rst
 além deste documento.
 
 Se as alterações afetarem as interfaces userland-kernel,
-por favor, envie ao mantenedor das MAN-PAGES (como listado no arquivo MAINTAINERS)
-um patch para as páginas de manual, ou pelo menos uma notificação da alteração,
-para que alguma informação chegue às páginas de manual. Mudanças na API
-do espaço de usuário também devem ser copiadas para linux-api@vger.kernel.org.
+por favor, envie ao mantenedor das MAN-PAGES (como listado no arquivo
+MAINTAINERS) um patch para as páginas de manual, ou pelo menos uma notificação
+da alteração, para que alguma informação chegue às páginas de manual. Mudanças
+na API do espaço de usuário também devem ser copiadas para
+linux-api@vger.kernel.org.
 
 
 Sem MIME, sem links, sem compressão, sem anexos. Apenas texto puro
@@ -435,8 +438,8 @@ se você pode certificar o seguinte::
             sei, é coberto por uma licença de código aberto apropriada
             e eu tenho o direito, sob essa licença, de enviar esse
             trabalho com modificações, tenham sido criadas no todo ou
-            em parte por mim, sob a mesma licença de código aberto (a menos que eu
-            tenha permissão para enviar sob uma licença diferente), conforme
+            em parte por mim, sob a mesma licença de código aberto (a menos que
+            eu tenha permissão para enviar sob uma licença diferente), conforme
             indicado no arquivo; ou
 
         (c) A contribuição foi fornecida diretamente a mim por alguma outra
@@ -445,8 +448,8 @@ se você pode certificar o seguinte::
         (d) Eu entendo e concordo que este projeto e a contribuição
             são públicos e que um registro da contribuição (incluindo todas
             as informações pessoais que eu envio com ela, incluindo meu
-            sign-off) é mantido indefinidamente e pode ser redistribuído de forma
-            consistente com este projeto ou com a(s) licença(s) de código
+            sign-off) é mantido indefinidamente e pode ser redistribuído de
+            forma consistente com este projeto ou com a(s) licença(s) de código
             aberto envolvida(s).
 
 então você apenas adiciona uma linha dizendo::
@@ -483,51 +486,55 @@ patch, mas deseja manifestar e registrar sua aprovação, ela pode
 pedir para ter uma linha Acked-by: adicionada ao changelog do patch.
 
 Acked-by: destina-se a ser usado por aqueles responsáveis ou envolvidos com o
-código afetado de uma forma ou de outra. Mais comumente, o mantenedor quando esse
-mantenedor não contribuiu nem encaminhou o patch.
+código afetado de uma forma ou de outra. Mais comumente, o mantenedor quando
+esse mantenedor não contribuiu nem encaminhou o patch.
 
-Acked-by: também pode ser usado por outras partes interessadas, como pessoas com conhecimento de
-domínio (por exemplo, o autor original do código sendo modificado), revisores
-do lado do espaço de usuário para um patch uAPI do kernel ou usuários-chave de um recurso. Opcionalmente,
-nestes casos, pode ser útil adicionar um "# Sufixo" para esclarecer seu significado::
+Acked-by: também pode ser usado por outras partes interessadas, como pessoas com
+conhecimento de domínio (por exemplo, o autor original do código sendo
+modificado), revisores do lado do espaço de usuário para um patch uAPI do kernel
+ou usuários-chave de um recurso. Opcionalmente, nestes casos, pode ser útil
+adicionar um "# Sufixo" para esclarecer seu significado::
 
 	Acked-by: The Stakeholder <stakeholder@example.org> # As primary user
 
-Acked-by: não é tão formal quanto Signed-off-by:. É um registro de que o avaliador
-pelo menos revisou o patch e indicou aceitação. Por isso, os responsáveis pela fusão de
-patches às vezes converterão manualmente um "sim, parece bom para mim" de um avaliador
-em um Acked-by: (mas note que geralmente é melhor pedir um
-ack explícito).
+Acked-by: não é tão formal quanto Signed-off-by:. É um registro de que o
+avaliador pelo menos revisou o patch e indicou aceitação. Por isso, os
+responsáveis pela fusão de patches às vezes converterão manualmente um "sim,
+parece bom para mim" de um avaliador em um Acked-by: (mas note que geralmente é
+melhor pedir um ack explícito).
 
-Acked-by: também é menos formal do que Reviewed-by:. Por exemplo, mantenedores podem
-usá-lo para sinalizar que estão de acordo com a inclusão de um patch, mas podem não tê-lo
-revisado tão minuciosamente como se um Reviewed-by: fosse fornecido. Da mesma forma, um
-usuário-chave pode não ter realizado uma revisão técnica do patch, mas ainda assim estar
-satisfeito com a abordagem geral, o recurso ou a interface voltada para o usuário.
+Acked-by: também é menos formal do que Reviewed-by:. Por exemplo, mantenedores
+podem usá-lo para sinalizar que estão de acordo com a inclusão de um patch, mas
+podem não tê-lo revisado tão minuciosamente como se um Reviewed-by: fosse
+fornecido. Da mesma forma, um usuário-chave pode não ter realizado uma revisão
+técnica do patch, mas ainda assim estar satisfeito com a abordagem geral, o
+recurso ou a interface voltada para o usuário.
 
 Acked-by: não indica necessariamente o reconhecimento de todo o patch.
 Por exemplo, se um patch afeta vários subsistemas e tem um Acked-by: de
 um mantenedor de subsistema, isso geralmente indica o reconhecimento apenas
 da parte que afeta o código desse mantenedor. O bom senso deve ser usado aqui.
-Em caso de dúvida, as pessoas devem consultar a discussão original nos arquivos da
-lista de discussão. Um "# Sufixo" também pode ser usado neste caso para esclarecer.
+Em caso de dúvida, as pessoas devem consultar a discussão original nos arquivos
+da lista de discussão. Um "# Sufixo" também pode ser usado neste caso para
+esclarecer.
 
 Se uma pessoa teve a oportunidade de comentar em um patch, mas não
-forneceu tais comentários, você pode opcionalmente adicionar uma tag ``Cc:`` ao patch.
-Esta tag documenta que partes potencialmente interessadas foram incluídas na
-discussão. Note que esta é uma de apenas três tags que você pode usar
-sem a permissão explícita da pessoa nomeada (veja 'Marcar pessoas requer
-permissão' abaixo para detalhes).
+forneceu tais comentários, você pode opcionalmente adicionar uma tag ``Cc:`` ao
+patch. Esta tag documenta que partes potencialmente interessadas foram incluídas
+na discussão. Note que esta é uma de apenas três tags que você pode usar sem a
+permissão explícita da pessoa nomeada (veja 'Marcar pessoas requer permissão'
+abaixo para detalhes).
 
 Co-developed-by: afirma que o patch foi co-criado por múltiplos desenvolvedores;
 é usado para dar atribuição a coautores (além do autor
-atribuído pela tag From:) quando várias pessoas trabalham em um único patch. Como
-Co-developed-by: denota autoria, cada Co-developed-by: deve ser imediatamente
-seguido por um Signed-off-by: do coautor associado. O procedimento padrão de assinatura
-se aplica, ou seja, a ordem das tags Signed-off-by: deve refletir a
-história cronológica do patch na medida do possível, independentemente se
-o autor for atribuído via From: ou Co-developed-by:. Notavelmente, o último
-Signed-off-by: deve ser sempre o do desenvolvedor que está enviando o patch.
+atribuído pela tag From:) quando várias pessoas trabalham em um único patch.
+Como Co-developed-by: denota autoria, cada Co-developed-by: deve ser
+imediatamente seguido por um Signed-off-by: do coautor associado. O procedimento
+padrão de assinatura se aplica, ou seja, a ordem das tags Signed-off-by: deve
+refletir a história cronológica do patch na medida do possível,
+independentemente se o autor for atribuído via From: ou Co-developed-by:.
+Notavelmente, o último Signed-off-by: deve ser sempre o do desenvolvedor que
+está enviando o patch.
 
 Note que a tag From: é opcional quando o autor no From: também é a pessoa (e
 e-mail) listada na linha From: do cabeçalho do e-mail.
@@ -559,13 +566,14 @@ Usando Reported-by:, Tested-by:, Reviewed-by:, Suggested-by: e Fixes:
 ---------------------------------------------------------------------
 
 A tag Reported-by dá crédito às pessoas que encontram bugs e os relatam e
-espera-se que isso as inspire a nos ajudar novamente no futuro. A tag destina-se a
-bugs; por favor, não a use para dar crédito a solicitações de recursos. A tag deve ser
-seguida por uma tag Closes: apontando para o relato, a menos que o relato não
-esteja disponível na web. A tag Link: pode ser usada em vez de Closes: se o patch
-corrigir uma parte do(s) problema(s) sendo relatado(s). Note que a tag Reported-by é
-uma de apenas três tags que você pode usar sem a permissão explícita da
-pessoa nomeada (veja 'Marcar pessoas requer permissão' abaixo para detalhes).
+espera-se que isso as inspire a nos ajudar novamente no futuro. A tag destina-se
+a bugs; por favor, não a use para dar crédito a solicitações de recursos. A tag
+deve ser seguida por uma tag Closes: apontando para o relato, a menos que o
+relato não esteja disponível na web. A tag Link: pode ser usada em vez de
+Closes: se o patch corrigir uma parte do(s) problema(s) sendo relatado(s). Note
+que a tag Reported-by é uma de apenas três tags que você pode usar sem a
+permissão explícita da pessoa nomeada (veja 'Marcar pessoas requer permissão'
+abaixo para detalhes).
 
 Uma tag Tested-by: indica que o patch foi testado com sucesso (em
 algum ambiente) pela pessoa nomeada. Esta tag informa aos mantenedores que
@@ -583,8 +591,8 @@ aceitável de acordo com a Declaração do Revisor::
 	     avaliar sua adequação e prontidão para inclusão no
 	     kernel mainline.
 
-	 (b) Quaisquer problemas, preocupações ou perguntas relacionadas ao patch
-	     foram comunicadas de volta ao remetente. Eu estou satisfeito
+	 (b) Quaisquer problemas, preocupações ou perguntas relacionadas ao
+	     patch foram comunicadas de volta ao remetente. Eu estou satisfeito
 	     com a resposta do remetente aos meus comentários.
 
 	 (c) Embora possa haver coisas que poderiam ser melhoradas com este
@@ -600,55 +608,57 @@ aceitável de acordo com a Declaração do Revisor::
 Uma tag Reviewed-by é uma declaração de opinião de que o patch é uma
 modificação apropriada do kernel sem nenhum problema técnico sério
 restante. Qualquer revisor interessado (que tenha feito o trabalho e seja uma
-pessoa com identidade conhecida) pode oferecer uma tag Reviewed-by para um patch. Esta tag
-serve para dar crédito aos revisores e para informar os mantenedores do grau de
-revisão que foi feito no patch. Tags Reviewed-by:, quando fornecidas por
-revisores conhecidos por entender a área de assunto e realizar revisões completas,
-normalmente aumentarão a probabilidade de seu patch entrar no kernel.
-
-Ambas as tags Tested-by e Reviewed-by, uma vez recebidas na lista de discussão do testador
-ou revisor, devem ser adicionadas pelo autor aos patches aplicáveis ao enviar as
-próximas versões. No entanto, se o patch mudou substancialmente na versão
-seguinte, essas tags podem não ser mais aplicáveis e, portanto, devem ser removidas.
-Normalmente, a remoção das tags Acked-by, Tested-by ou Reviewed-by de alguém deve ser
-mencionada no changelog do patch com uma explicação (após o separador '---').
+pessoa com identidade conhecida) pode oferecer uma tag Reviewed-by para um
+patch. Esta tag serve para dar crédito aos revisores e para informar os
+mantenedores do grau de revisão que foi feito no patch. Tags Reviewed-by:,
+quando fornecidas por revisores conhecidos por entender a área de assunto e
+realizar revisões completas, normalmente aumentarão a probabilidade de seu patch
+entrar no kernel.
+
+Ambas as tags Tested-by e Reviewed-by, uma vez recebidas na lista de discussão
+do testador ou revisor, devem ser adicionadas pelo autor aos patches aplicáveis
+ao enviar as próximas versões. No entanto, se o patch mudou substancialmente na
+versão seguinte, essas tags podem não ser mais aplicáveis e, portanto, devem ser
+removidas. Normalmente, a remoção das tags Acked-by, Tested-by ou Reviewed-by de
+alguém deve ser mencionada no changelog do patch com uma explicação (após o
+separador '---').
 
 Uma tag Suggested-by: indica que a ideia do patch foi sugerida pela pessoa
 nomeada e garante crédito à pessoa pela ideia: se creditarmos diligentemente
-nossos relatores de ideias, eles serão, com sorte, inspirados a nos ajudar novamente no
-futuro. Note que esta é uma de apenas três tags que você pode usar sem
-permissão explícita da pessoa nomeada (veja 'Marcar pessoas requer
+nossos relatores de ideias, eles serão, com sorte, inspirados a nos ajudar
+novamente no futuro. Note que esta é uma de apenas três tags que você pode usar
+sem permissão explícita da pessoa nomeada (veja 'Marcar pessoas requer
 permissão' abaixo para detalhes).
 
 Uma tag Fixes: indica que o patch corrige um bug em um commit anterior. Ela
-é usada para facilitar a determinação de onde um problema se originou, o que pode ajudar
-na revisão da correção de um bug. Esta tag também auxilia a equipe do kernel estável a determinar
-quais versões do kernel estável devem receber sua correção. Este é o método preferido
-para indicar um bug corrigido pelo patch. Veja :ref:`pt_BR_describe_changes`
-para mais detalhes.
+é usada para facilitar a determinação de onde um problema se originou, o que
+pode ajudar na revisão da correção de um bug. Esta tag também auxilia a equipe
+do kernel estável a determinar quais versões do kernel estável devem receber sua
+correção. Este é o método preferido para indicar um bug corrigido pelo patch.
+Veja :ref:`pt_BR_describe_changes` para mais detalhes.
 
 Nota: Anexar uma tag Fixes: não subverte o processo de regras do kernel
-estável, nem o requisito de enviar em Cc: para stable@vger.kernel.org em todos os patches
-candidatos estáveis. Para mais informações, por favor, leia
+estável, nem o requisito de enviar em Cc: para stable@vger.kernel.org em todos
+os patches candidatos estáveis. Para mais informações, por favor, leia
 Documentation/process/stable-kernel-rules.rst.
 
-Por fim, embora fornecer tags seja bem-vindo e tipicamente muito apreciado, por favor
-note que os signatários (ou seja, remetentes e mantenedores) podem usar sua discrição ao
-aplicar as tags oferecidas.
+Por fim, embora fornecer tags seja bem-vindo e tipicamente muito apreciado, por
+favor note que os signatários (ou seja, remetentes e mantenedores) podem usar
+sua discrição ao aplicar as tags oferecidas.
 
 
 Marcar pessoas requer permissão
 -------------------------------
 
-Tenha cuidado ao adicionar as tags mencionadas acima aos seus patches, pois todas
-exceto Cc:, Reported-by: e Suggested-by: precisam de permissão explícita da
-pessoa nomeada. Para essas três, a permissão implícita é suficiente se a pessoa
-contribuiu para o kernel Linux usando esse nome e endereço de e-mail de acordo
-com os arquivos do lore ou o histórico de commits -- e no caso de Reported-by:
-e Suggested-by: tenha feito o relato ou sugestão em público. Note que o
-bugzilla.kernel.org é um local público nesse sentido, mas os endereços de e-mail
-usados lá são privados; portanto, não os exponha em tags, a menos que a pessoa
-os tenha usado em contribuições anteriores.
+Tenha cuidado ao adicionar as tags mencionadas acima aos seus patches, pois
+todas exceto Cc:, Reported-by: e Suggested-by: precisam de permissão explícita
+da pessoa nomeada. Para essas três, a permissão implícita é suficiente se a
+pessoa contribuiu para o kernel Linux usando esse nome e endereço de e-mail de
+acordo com os arquivos do lore ou o histórico de commits -- e no caso de
+Reported-by: e Suggested-by: tenha feito o relato ou sugestão em público. Note
+que o bugzilla.kernel.org é um local público nesse sentido, mas os endereços de
+e-mail usados lá são privados; portanto, não os exponha em tags, a menos que a
+pessoa os tenha usado em contribuições anteriores.
 
 .. _pt_BR_the_canonical_patch_format:
 
@@ -656,9 +666,10 @@ O formato canônico do patch
 ---------------------------
 
 Esta seção descreve como o próprio patch deve ser formatado. Note
-que, se você tiver seus patches armazenados em um repositório ``git``, a formatação
-adequada do patch pode ser obtida com ``git format-patch``. As ferramentas não podem criar
-o texto necessário, no entanto, portanto, leia as instruções abaixo de qualquer maneira.
+que, se você tiver seus patches armazenados em um repositório ``git``, a
+formatação adequada do patch pode ser obtida com ``git format-patch``. As
+ferramentas não podem criar o texto necessário, no entanto, portanto, leia as
+instruções abaixo de qualquer maneira.
 
 Linha de Assunto
 ^^^^^^^^^^^^^^^^
@@ -695,19 +706,19 @@ O ``subsystem`` no Assunto do e-mail deve identificar qual
 área ou subsistema do kernel está recebendo o patch.
 
 A ``frase de resumo`` no Assunto do e-mail deve descrever de forma concisa
-o patch que esse e-mail contém. A ``frase de resumo`` não deve ser um nome de arquivo.
-Não use a mesma ``frase de resumo`` para cada patch em uma série de patches inteira (onde uma ``série
-de patches`` é uma sequência ordenada de múltiplos patches relacionados).
+o patch que esse e-mail contém. A ``frase de resumo`` não deve ser um nome de
+arquivo. Não use a mesma ``frase de resumo`` para cada patch em uma série de
+patches inteira (onde uma ``série de patches`` é uma sequência ordenada de
+múltiplos patches relacionados).
 
 Tenha em mente que a ``frase de resumo`` do seu e-mail se torna um
-identificador globalmente único para aquele patch. Ela se propaga por todo o caminho
-até o changelog do ``git``. A ``frase de resumo`` pode ser usada posteriormente em
-discussões de desenvolvedores que se referem ao patch. As pessoas vão querer
-pesquisar no Google pela ``frase de resumo`` para ler a discussão sobre esse
-patch. Também será a única coisa que as pessoas poderão ver rapidamente
-quando, dois ou três meses depois, estiverem passando por talvez
-milhares de patches usando ferramentas como ``gitk`` ou ``git log
---oneline``.
+identificador globalmente único para aquele patch. Ela se propaga por todo o
+caminho até o changelog do ``git``. A ``frase de resumo`` pode ser usada
+posteriormente em discussões de desenvolvedores que se referem ao patch. As
+pessoas vão querer pesquisar no Google pela ``frase de resumo`` para ler a
+discussão sobre esse patch. Também será a única coisa que as pessoas poderão ver
+rapidamente quando, dois ou três meses depois, estiverem passando por talvez
+milhares de patches usando ferramentas como ``gitk`` ou ``git log --oneline``.
 
 Por essas razões, o ``resumo`` não deve ter mais de 70-75
 caracteres, e deve descrever tanto o que o patch altera, quanto
@@ -759,13 +770,13 @@ Corpo da Explicação
 
 O corpo da explicação será commitado no changelog
 permanente da fonte, então deve fazer sentido para um leitor competente que já
-esqueceu há muito tempo os detalhes imediatos da discussão que podem ter levado a
-este patch. Incluir sintomas da falha que o patch aborda
-(mensagens de log do kernel, mensagens oops, etc.) é especialmente útil para
-pessoas que possam estar pesquisando nas mensagens de commit procurando pelo patch
-aplicável. O texto deve ser escrito com detalhes suficientes para que, quando lido
-semanas, meses ou até anos depois, possa dar ao leitor os detalhes
-necessários para compreender o raciocínio do **por que** o patch foi criado.
+esqueceu há muito tempo os detalhes imediatos da discussão que podem ter levado
+a este patch. Incluir sintomas da falha que o patch aborda (mensagens de log do
+kernel, mensagens oops, etc.) é especialmente útil para pessoas que possam estar
+pesquisando nas mensagens de commit procurando pelo patch aplicável. O texto
+deve ser escrito com detalhes suficientes para que, quando lido semanas, meses
+ou até anos depois, possa dar ao leitor os detalhes necessários para compreender
+o raciocínio do **por que** o patch foi criado.
 
 Se um patch corrige uma falha de compilação, pode não ser necessário incluir
 _todas_ as falhas de compilação; apenas o suficiente para que seja provável que
@@ -777,11 +788,11 @@ alguém pesquisando pelo patch possa encontrá-lo. Como na ``frase de resumo``,
 Backtraces em mensagens de commit
 """""""""""""""""""""""""""""""""
 
-Backtraces ajudam a documentar a cadeia de chamadas que leva a um problema. No entanto,
-nem todos os backtraces são úteis. Por exemplo, as cadeias de chamadas iniciais de boot são
-únicas e óbvias. Copiar a saída dmesg completa verbatim, no entanto,
-adiciona informações que distraem, como timestamps, listas de módulos, dumps de
-registradores e pilhas.
+Backtraces ajudam a documentar a cadeia de chamadas que leva a um problema. No
+entanto, nem todos os backtraces são úteis. Por exemplo, as cadeias de chamadas
+iniciais de boot são únicas e óbvias. Copiar a saída dmesg completa verbatim, no
+entanto, adiciona informações que distraem, como timestamps, listas de módulos,
+dumps de registradores e pilhas.
 
 Portanto, os backtraces mais úteis devem destilar as informações
 relevantes do dump, o que facilita o foco no problema
@@ -804,10 +815,11 @@ Um bom uso para os comentários adicionais após o marcador ``---`` é
 para um ``diffstat``, para mostrar quais arquivos mudaram, e o número de
 linhas inseridas e excluídas por arquivo. Um ``diffstat`` é especialmente útil
 em patches maiores. Se você for incluir um ``diffstat`` após o
-marcador ``---``, por favor, use as opções do ``diffstat`` ``-p 1 -w 70`` para que
-os nomes dos arquivos sejam listados a partir do topo da árvore de código-fonte do kernel e não
-usem muito espaço horizontal (cabem facilmente em 80 colunas, talvez com algum
-recuo). (o ``git`` gera diffstats apropriados por padrão.)
+marcador ``---``, por favor, use as opções do ``diffstat`` ``-p 1 -w 70`` para
+que os nomes dos arquivos sejam listados a partir do topo da árvore de
+código-fonte do kernel e não usem muito espaço horizontal (cabem facilmente em
+80 colunas, talvez com algum recuo). (o ``git`` gera diffstats apropriados por
+padrão.)
 
 Outros comentários relevantes apenas para o momento ou para o mantenedor, não
 adequados para o changelog permanente, também devem ir aqui. Um bom
@@ -820,8 +832,9 @@ faz parte do changelog que é commitado na árvore git. É
 informação adicional para os revisores. Se for colocada acima das
 tags de commit, precisará de interação manual para removê-la. Se estiver abaixo
 da linha separadora, ela é automaticamente removida ao aplicar o
-patch. Se disponíveis, adicionar links para as versões anteriores do patch (por exemplo,
-link do arquivo lore.kernel.org) é recomendado para ajudar os revisores::
+patch. Se disponíveis, adicionar links para as versões anteriores do patch (por
+exemplo, link do arquivo lore.kernel.org) é recomendado para ajudar os
+revisores::
 
   <commit message>
   ...
@@ -845,23 +858,24 @@ Cabeçalhos In-Reply-To explícitos
 
 Pode ser útil adicionar manualmente cabeçalhos In-Reply-To: a um patch
 (por exemplo, ao usar ``git send-email``) para associar o patch com
-discussões relevantes anteriores, por exemplo, para vincular uma correção de bug ao e-mail com
-o relatório do bug. No entanto, para uma série de múltiplos patches, geralmente é
-melhor evitar usar In-Reply-To: para vincular a versões mais antigas da
-série. Desta forma, múltiplas versões do patch não se tornam uma
+discussões relevantes anteriores, por exemplo, para vincular uma correção de bug
+ao e-mail com o relatório do bug. No entanto, para uma série de múltiplos
+patches, geralmente é melhor evitar usar In-Reply-To: para vincular a versões
+mais antigas da série. Desta forma, múltiplas versões do patch não se tornam uma
 floresta incontrolável de referências nos clientes de e-mail. Se um link for
 útil, você pode usar o redirecionador https://lore.kernel.org/ (por exemplo, no
-texto do e-mail de capa) para vincular a uma versão anterior da série de patches.
+texto do e-mail de capa) para vincular a uma versão anterior da série de
+patches.
 
 
 Informações sobre a árvore base
 -------------------------------
 
-Quando outros desenvolvedores recebem seus patches e iniciam o processo de revisão,
-é absolutamente necessário que eles saibam qual é o commit/branch
-base no qual seu trabalho se aplica, considerando a enorme quantidade de
-árvores de mantenedores presentes hoje em dia. Note novamente a entrada **T:** no
-arquivo MAINTAINERS explicado acima.
+Quando outros desenvolvedores recebem seus patches e iniciam o processo de
+revisão, é absolutamente necessário que eles saibam qual é o commit/branch base
+no qual seu trabalho se aplica, considerando a enorme quantidade de árvores de
+mantenedores presentes hoje em dia. Note novamente a entrada **T:** no arquivo
+MAINTAINERS explicado acima.
 
 Isso é ainda mais importante para processos automatizados de CI que tentam
 executar uma série de testes a fim de estabelecer a qualidade da sua
@@ -901,16 +915,16 @@ opção.
 
     A funcionalidade ``--base`` foi introduzida no git versão 2.9.0.
 
-Se você não estiver usando git para formatar seus patches, você ainda pode incluir
-o mesmo trailer ``base-commit`` para indicar o hash do commit da árvore
-na qual seu trabalho se baseia. Você deve adicioná-lo na cover
-letter (carta de apresentação) ou no primeiro patch da série e ele deve ser colocado
-abaixo da linha ``---`` ou bem no final de todo o outro
-conteúdo, logo antes da sua assinatura de e-mail.
+Se você não estiver usando git para formatar seus patches, você ainda pode
+incluir o mesmo trailer ``base-commit`` para indicar o hash do commit da árvore
+na qual seu trabalho se baseia. Você deve adicioná-lo na cover letter (carta de
+apresentação) ou no primeiro patch da série e ele deve ser colocado abaixo da
+linha ``---`` ou bem no final de todo o outro conteúdo, logo antes da sua
+assinatura de e-mail.
 
-Certifique-se de que o commit base está em uma árvore oficial de mantenedor/mainline
-e não em alguma árvore interna acessível apenas por você - caso contrário seria
-inútil.
+Certifique-se de que o commit base está em uma árvore oficial de
+mantenedor/mainline e não em alguma árvore interna acessível apenas por você -
+caso contrário seria inútil.
 
 Ferramentas
 -----------
@@ -926,8 +940,8 @@ Referências
 Andrew Morton, "The perfect patch" (tpp).
   <https://www.ozlabs.org/~akpm/stuff/tpp.txt>
 
-Jeff Garzik, "Linux kernel patch submission format".
-  <https://web.archive.org/web/20180829112450/http://linux.yyz.us/patch-format.html>
+Jeff Garzik, "`Linux kernel patch submission format <https://web.archive.org/
+web/20180829112450/http://linux.yyz.us/patch-format.html>`_".
 
 Greg Kroah-Hartman, "How to piss off a kernel subsystem maintainer".
   <http://www.kroah.com/log/linux/maintainer.html>
-- 
2.47.3


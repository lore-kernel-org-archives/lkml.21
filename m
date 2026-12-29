Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558715;
	b=fbfBsxduaKfql/6zSEo45jHqhYSf21cMlWTB0RiROSdtKgNdwXuYuNZKI94leJ3lH5Xm
	 RQ+5u0amoQqxJbC/yz6VlgsJG47tNd73rHM6PphwAwQhSfJ2aHKidNB6DRA8JClJHlot+
	 oVGQm6/mjaWw8prV7GCXXZB4l/zCXzRg7hlfqgsz6Gzv3OtGhuWtQPZm0wfOZKY6oHFTT
	 aoNp5m1lWAlsEG0OEZ0HzOLk2Lllx2g8WD4jTCssXvY4l2QAHgYNLWoAsKNfB/LI4OMpV
	 rEys1yTYYHkpIokqqSqqiKK20rhXYG3r7+JWN28uYEqdCRucJ2aSa9egfYoLfdQCNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0l8Wa6XW5nmyQXTLNm/5qNmu2NRYbPQVAs42D5TfaA=;
	b=qyWCEX+6u0aKAb/ififLwtTAC6SK/ZAaL/5a8707aWc/Yb61t9NMihoy9EhrXSGNMoPJ
	 ieEpXc9EvJnGoki6uMl+5zq4T3l5POn1FVUP42KFePLo7lIoZmJe37lTrYJO277fa5rYq
	 WDKjANZSdUt0ItjXCPhw2No5ndzcPZmvD+hEj8n437EFobXQtfGQSF7et7L6SUE1d0Pn6
	 JpGH5IHxYhQI3e5qZ9caVR592ov1wNlARS+kU2vCDt7mdSEtGG29hDbYOoCwDuSvNT2MO
	 lFtsSg/H/Syux+Ch1QUDoMzQuuF6o9+QarLELOI6mAfQ4Mc2gjoHEJyTcaK1smE6IVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvoebYld;
	arc=none smtp.remote-ip=74.125.225.132
Received: from mail-wm2-f4.google.com (mail-wm2-f4.google.com [74.125.225.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0270606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0270606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvoebYld
Received: by mail-wm2-f4.google.com with SMTP id 5b1f17b1804b1-4bd94170900so2029445e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558713; x=1799163513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0l8Wa6XW5nmyQXTLNm/5qNmu2NRYbPQVAs42D5TfaA=;
        b=wvoebYldBYgkH01cHWd6qZV8/efXWKlWtxSpk7H+ffejBVpG8deqIgvGbPEJW+YJOP
         4ESaW87AqCoLSu7bKJyjf6nCwvzvBCPKvQt6hbbwdx6B5egN5Jkd448vmmeJCJAVy4uw
         eopTwGwz2GyvkaTo997KA+FCDYMR3xlwQV9a3AuZuglzEDKKFmU81XYazWt5sGvkZfmH
         DeIoIvZRXtssvOMCp4QtHCuY2fVFYTd0w5Waw6KFyjdtNfexmhi+Ngj5+/qyOpbAy0vq
         IGOWNUy4/YkZ9JP8sI+fJg2EQ35C31/+yQaIPjpdX4gSuqzx5H31Jz1ykWuZU5vPzpa6
         SPTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558713; x=1799163513;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0l8Wa6XW5nmyQXTLNm/5qNmu2NRYbPQVAs42D5TfaA=;
        b=lX3zUZFrjqSdrDzU9YTu6Ej2EVC1ugWprSLKoOXgUSMsifFc2s6Qdg+kcTCuWB+Lwz
         7ajZ5lDAZ/3VxWLG+/76FX2Uoyx1Ekyu/XeLugwi9AhF3j0MyKihOxJdtmH/z5f2B/vk
         UKPfd7z7nETBHNkYQ9e4y58tj5iod2jqdEYC+QPwpJuIXuAQIP/pZi94XsUHmLTVKveX
         O4a8xEV0E2JMSme3CPcJQbog60l3YcAZKv3lCXowzdvpX3aGdHQSuFHL2D8S/6bk2/Ci
         A9n4V7aOrYo9ppW6rbfW/Wlj29y0PkDOEIJO3E9DXkJiob3Jh/eD9r1jqKmLe9UF/1OB
         1d/Q==
X-Forwarded-Encrypted: i=1; AL+hErGPyRqcxrEC/fOJoHqB9ZQH/7h0IOvOdG/99nV7sVvbsrVwbw4iLlLO9md+HEsrrW3B0/DYgTxcJ6UD11c=@vger.kernel.org
X-Gm-Message-State: AB4q+uENoifzbSfJ/Qe3PzFWEsHtquq+cH8IZsI1NW9Z5oGyhXe/OHKb
	+VbZLSpYNVpn9UjIV3YJiLAX9x850n3sMtcEdM6dLE4HKy1/xrtIuCML
X-Gm-Gg: AZFdTZevclpP3fDgWNCkHms+w7Ngq9APmPqoZmqyfFFej2YZSMRg6tr3C11r6cLJuIp
	r831V7NE7MI5GRqhpxyYxDAyRp0/iWE2ATxwMRCt/2AbEZr/uewyLNvyGKA83eOW5IKyAhtq+g0
	n6PT8/faK13t4Y5VG1y5IlVNGujlFl+aQqHxre+tPCOJS2kfYuHKUGlrdETVW97yzG2yNyvZxBK
	bw/zkvO5IGRxicSm2tuMA1Xd0Nq0sVMkmCF4xWrL5m1HhsbgroyRJnaxYOVo8rhVG1zVQd9BdIP
	4a+HOZLXUzKMrfcACgXfax5817rK7hjvyvop38gTb9TLShua81pbICWvUpRlQ/h4zyAElciafKy
	NCu3y8nquK4RdIBKc0jw84dXhrDLYII3nu4KQs+tT+ImkSNb//GWg6oMpV9fb2sVrGTBsD++kVR
	DTROuu2AvsZtajM4F7Fet51pSGVQfenr3fsOhGcNgt96yprLIBzWRfkUY+mbetjyuiFnhr6dR3b
	c1uLohlBRM0vEXeBuJ9p1m/H3iEqletWkmazoDjIuiM2I57rC743uJPVPxKDndVrbeaLa3+z8EG
	MxKAqaGJuXGL+2CdEap7wAh6rNwF+fZSXo6wraWb6zQuHPQ6W8+juE5rEWZ6TwAoDk7QHtmRQCB
	IKIT2Tbw=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr355922005e9.1.1798558713045;
        Tue, 29 Dec 2026 07:38:33 -0800 (PST)
Received: from localhost.localdomain ([196.32.198.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm648662895e9.1.2026.12.29.07.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:38:32 -0800 (PST)
From: "Efraim E. Vander" <efraimvander64@gmail.com>
To: Daniel Pereira <daniel.pereira@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Efraim Vander <efraimvander64@gmail.com>,
	Lucas Adryell <lucasadramalho@gmail.com>
Subject: [PATCH v4] docs: pt_BR: Translate admin-guide/cpu-load.rst
Date: Tue, 29 Dec 2026 15:37:38 +0000
Message-ID: <20261229153738.64017-1-efraimvander64@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Add the Brazilian Portuguese translation of the CPU load
documentation.

Update the admin-guide index to include the translated
document and remove it from the translation TODO list.

Tested-by: Lucas Adryell <lucasadramalho@gmail.com>
Signed-off-by: Efraim E. Vander <efraimvander64@gmail.com>
---
Changes in v4:
- Fix the alignment of the right vertical bar in the
  CPU load diagram.
- Retain the Tested-by tag from Lucas Adryell.

Changes in v3:
- Move cpu-load to the Core-kernel subsystems section
  to match the English admin-guide index.

Changes in v2:
- Add cpu-load to the admin-guide toctree.
- Remove cpu-load from the translation TODO list.
 .../pt_BR/admin-guide/cpu-load.rst            | 119 ++++++++++++++++++
 .../translations/pt_BR/admin-guide/index.rst  |   6 +-
 2 files changed, 124 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/pt_BR/admin-guide/cpu-load.rst

diff --git a/Documentation/translations/pt_BR/admin-guide/cpu-load.rst b/Documentation/translations/pt_BR/admin-guide/cpu-load.rst
new file mode 100644
index 000000000..2b1c34523
--- /dev/null
+++ b/Documentation/translations/pt_BR/admin-guide/cpu-load.rst
@@ -0,0 +1,119 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=============
+Carga da CPU
+=============
+
+O Linux exporta diversas informações por meio de ``/proc/stat`` e
+``/proc/uptime``, que ferramentas do espaço do usuário, como ``top(1)``,
+utilizam para calcular o tempo médio que o sistema passou em determinado
+estado, por exemplo::
+
+    $ iostat
+    Linux 2.6.18.3-exp (linmac)     02/20/2007
+
+    avg-cpu:  %user   %nice %system %iowait  %steal   %idle
+              10.01    0.00    2.92    5.44    0.00   81.63
+
+    ...
+
+Nesse caso, o sistema considera que, durante o período de amostragem
+padrão, passou 10,01% do tempo executando tarefas no espaço do usuário,
+2,92% no kernel e permaneceu ocioso durante 81,63% do tempo.
+
+Na maioria dos casos, as informações de ``/proc/stat`` refletem a
+realidade com bastante precisão. No entanto, devido à forma e ao momento
+em que o kernel coleta esses dados, às vezes não se pode confiar neles.
+
+Então, como essas informações são coletadas? Sempre que uma interrupção
+do temporizador é sinalizada, o kernel verifica que tipo de tarefa
+estava em execução naquele momento e incrementa o contador correspondente
+ao tipo/estado dessa tarefa. O problema é que o sistema pode ter alternado
+entre vários estados diversas vezes entre duas interrupções do
+temporizador, mas o contador é incrementado apenas para o último estado.
+
+Exemplo
+-------
+
+Imagine um sistema com uma única tarefa que consome ciclos de CPU
+periodicamente da seguinte maneira::
+
+     Linha do tempo entre duas interrupções do temporizador
+    |--------------------------------------|
+     ^                                    ^
+     |_ algo começa a trabalhar           |
+                                          |_ algo entra em suspensão
+                                         (mas é despertado pouco depois)
+
+Na situação acima, a carga do sistema será de 0% de acordo com
+``/proc/stat`` (pois a interrupção do temporizador sempre ocorrerá
+quando o sistema estiver executando a rotina de ociosidade), mas,
+na realidade, a carga estará mais próxima de 99%.
+
+É possível imaginar muitas outras situações em que esse comportamento
+do kernel levará a informações bastante inconsistentes em ``/proc/stat``::
+
+
+	/* gcc -o hog smallhog.c */
+	#include <time.h>
+	#include <limits.h>
+	#include <signal.h>
+	#include <sys/time.h>
+	#define HIST 10
+
+	static volatile sig_atomic_t stop;
+
+	static void sighandler(int signr)
+	{
+		(void) signr;
+		stop = 1;
+	}
+
+	static unsigned long hog (unsigned long niters)
+	{
+		stop = 0;
+		while (!stop && --niters);
+		return niters;
+	}
+
+	int main (void)
+	{
+		int i;
+		struct itimerval it = {
+			.it_interval = { .tv_sec = 0, .tv_usec = 1 },
+			.it_value    = { .tv_sec = 0, .tv_usec = 1 } };
+		sigset_t set;
+		unsigned long v[HIST];
+		double tmp = 0.0;
+		unsigned long n;
+		signal(SIGALRM, &sighandler);
+		setitimer(ITIMER_REAL, &it, NULL);
+
+		hog (ULONG_MAX);
+		for (i = 0; i < HIST; ++i) v[i] = ULONG_MAX - hog(ULONG_MAX);
+		for (i = 0; i < HIST; ++i) tmp += v[i];
+		tmp /= HIST;
+		n = tmp - (tmp / 3.0);
+
+		sigemptyset(&set);
+		sigaddset(&set, SIGALRM);
+
+		for (;;) {
+			hog(n);
+			sigwait(&set, &i);
+		}
+		return 0;
+	}
+
+
+Referências
+-----------
+
+- https://lore.kernel.org/r/loom.20070212T063225-663@post.gmane.org
+- Documentation/filesystems/proc.rst (1.8)
+
+
+Agradecimentos
+--------------
+
+Con Kolivas, Pavel Machek
diff --git a/Documentation/translations/pt_BR/admin-guide/index.rst b/Documentation/translations/pt_BR/admin-guide/index.rst
index cb5a64f82..3fd434daa 100644
--- a/Documentation/translations/pt_BR/admin-guide/index.rst
+++ b/Documentation/translations/pt_BR/admin-guide/index.rst
@@ -104,12 +104,16 @@ Estes documentos descrevem interfaces de administração dos subsistemas
 centrais do kernel, que provavelmente são de interesse em quase qualquer
 sistema.
 
+.. toctree::
+   :maxdepth: 1
+
+   cpu-load
+
 Todolist:
 
 *   cgroup-v2
 *   cgroup-v1/index
 *   cpu-isolation
-*   cpu-load
 *   mm/index
 *   module-signing
 *   namespaces/index
-- 
2.43.0


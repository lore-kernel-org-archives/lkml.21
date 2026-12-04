Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368949;
	b=2rpAwmY2M1Qjp8tIXFnKIefVGocCseLD2cwFSsmRkYIHyLSYylImR0KTlocFRCWnX07/
	 YspTYENDWg0XlpeZ0algSKA97Gr1djz235NxYGMjlmjv9V+DAu3FX781XhXBeLDF/iql8
	 qBKI0ftiD9cp+WpE0RcZvndSr4pNlzxjMPfz2sf7/sLYHh0YFLsMYIKt/mPsmzBechG5D
	 IDeIR5DVFnfpxAaE361FsqBzVWO9qC2FBWJS0exAByg/QfzCO5FtOxpdMb8MbvmvewTJr
	 i3YMQ6OLYJVBF9SMKvUyvqxwq2QM7QnrlmJ8yvuRhYJ1QB3FpURagaSFw2m5sseRCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TBtNbYa+KklutZRGd+s/sUwvQ0gE6xt3Q/7IfurZ2Hw=;
	b=X73q/pNVmb8LwrIHuWIwtloUTS1ytI1lnQCtnwOsDnI6Fs/01DUlotAQsKvEjSnAu/XU
	 V4xOlZMqK/cCqVn0Ew6jiuoEgQw5tWIHziVWhiY53bDmjh+WIDqNDTZVDv64AhsnkYkAX
	 ppmSRgUHnzCBuKHiss+BHyyXEWHkpJVRsCLA9pssVoCATPAUcB+r3GTAYCiQfsBVx5Ct+
	 GBCaQPT65bHu3LJ26Z9yz8IXGPi1y3+pcKKGJzpj5DpQkXfKn+k+a8kqvJdkxxSIHsvu7
	 tRyRLRnxjWP5RMyeO6m0rOVLtIhea1xTCgJoyZiZ9FGPsVCwPOHnJx+LutyNx5pKucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gqGv2VzI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6BF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gqGv2VzI
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Z4uo1276713;
	Fri, 4 Dec 2026 07:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TBtNbY
	a+KklutZRGd+s/sUwvQ0gE6xt3Q/7IfurZ2Hw=; b=gqGv2VzIjbCyMuJs+F3GLj
	LECgdh8ZBA8ZBP6yABkM2wzcW2aUA5pnBpoNVcWAvsaJBcrEN5+opuymxN9Tt1I3
	eyPngLE4Qhd23usQHgLOT8/Qwn/mraZtdZPEH11Yl/xTbwCpEqUJq/W1LXC5bnCa
	TFKEDt9v6WNrQ9Czx3nEHJaWI4oIGW5TLD4U37gl9TTVenUwS5atpSg/DrUBgqFG
	i+5HNrJj1OFmzol6PN7agasgmVCz/Wxj9qDUH0NHRIUjwDaVoWs2g33wA7eH87fl
	zDCVJ3Ia7GqBIiwDIcUJ7tRSFl6ItMcH/gGJ2CwL55gEnomm3z757s2ZP0JtPLLg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg09pk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 07:22:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46Hm4Y204010;
	Fri, 4 Dec 2026 07:22:02 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9s5de-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 07:22:02 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B47M00521234324
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 07:22:00 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6BC315805C;
	Fri,  4 Dec 2026 07:22:00 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 44A0B5805A;
	Fri,  4 Dec 2026 07:21:56 +0000 (GMT)
Received: from [9.123.1.0] (unknown [9.123.1.0])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 07:21:55 +0000 (GMT)
Message-ID: <705355bb-89ac-4971-b32f-b8088f9d7f15@linux.ibm.com>
Date: Fri, 4 Dec 2026 12:51:54 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] powerpc/hw_breakpoint: Fix NULL pointer dereference in
 thread_change_pc()
To: Gautam Menghani <gautam@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ravi.bangoria@linux.ibm.com,
        linux-kernel@vger.kernel.org
References: <20261126230422.1533-1-sridharm@linux.ibm.com>
 <awlKzM0YWWrCueMi@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
Content-Language: en-US
From: Sridhar Markonda <sridharm@linux.ibm.com>
In-Reply-To: <awlKzM0YWWrCueMi@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: qOUdWzQJ920uc4ln8OgrFAluUq6BQH1g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX+igd6pBMGyzA
 e0HsCyb2JI/yhhXN+nEs3E5qEV7Kk+NZqHCkkMagsoJULArJLxD1d3Ie+bZk0LVPpJUJ77dmCBb
 AQrbm7Lt/+R8DLpvxfx+FA4nr6gTRBc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX4AsCFXpWHxSR
 uZPYRYgERqd77f9HTPHvJZLJ09iCOKoO4WOYjy8+5fjG0VtvNDIBCkwLB7geHbWTDWAhVKc6LAr
 76/PHKWAehQRGLOqJwX3LbIHDJib/4rv5QdQX8hbcJd9mNSGxP43TQFVwwaB4LdO8oUn4mh6JP0
 GsDBLdswZ9rcV0oTSscxFS7H+UNUhRP20ZXqYGeNpFMOzIwjBVlPM8Jdlnxf0D1AAmL1zip34UM
 mjxngIb53VVYCXy/l37bubk3UfWOyp3UbSalOIMfa3AsNQM2dPKFCmyfNFe8TdM0vf0K4eD3CJq
 pZP1yvWdstiZQUvuffqdYCSzlxBEoVCBFLUXQldRv8apmda+4dDrmo5vDB4ypLQIErf192ZtE0F
 X2j2izIDqXpAX5aRgRY3+CcZEaQDZGS+iFaByvjg0PVoXX4TVFIWAamrMQCuZFOHw6fxLpPdS+J
 ++tQGt4GlzUrPnIaxeQ==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b126a1b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=_x5X-Ijl6fOn7455mRkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: hWy4tZFCKEhGPP08MTpdhKYYBqWVH6uZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040028

This issue was found by a local syzkaller instance running on
qemu-system-ppc64 (POWER10), not by upstream syzbot, so there is no
public syzbot report or Closes tag.

Syzkaller did not generate a standalone reproducer. Based on the crash
trace, I created the reproducer below. It installs a single hardware
watchpoint using perf_event_open() and repeatedly triggers it, while a
second thread continuously sends SIGUSR1 to the watched thread.
This exercises the thread_change_pc() reset path while a watchpoint is
in perf_single_step state.

On a POWER10 LPAR running an unpatched kernel, it crashes immediately
with the NULL pointer dereference. With the proposed fix applied, it
runs to completion.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <signal.h>
#include <pthread.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <linux/perf_event.h>
#include <linux/hw_breakpoint.h>

static volatile int watch_target = 0;
static volatile int running = 1;

/* Signal handler: its delivery forces arch_do_signal_or_restart -> 
thread_change_pc */
static void sig_handler(int sig)
{
     /* Handled */
}

/* Thread that rapidly fires signals at the main thread */
static void *signal_flooder(void *arg)
{
     pthread_t target_thread = *(pthread_t *)arg;
     while (running) {
         pthread_kill(target_thread, SIGUSR1);
         usleep(10);
     }
     return NULL;
}

int main(void)
{
     struct sigaction sa;
     struct perf_event_attr pe;
     pthread_t flooder;
     pthread_t main_thread = pthread_self();
     int fd;

     /* 1. Register signal handler */
     memset(&sa, 0, sizeof(sa));
     sa.sa_handler = sig_handler;
     sigaction(SIGUSR1, &sa, NULL);

     /* 2. Configure 1 hardware watchpoint (slot 0) */
     memset(&pe, 0, sizeof(pe));
     pe.type = PERF_TYPE_BREAKPOINT;
     pe.size = sizeof(struct perf_event_attr);
     pe.bp_type = HW_BREAKPOINT_W;
     pe.bp_addr = (unsigned long)&watch_target;
     pe.bp_len = sizeof(int);
     pe.disabled = 0;

     fd = syscall(__NR_perf_event_open, &pe, 0, -1, -1, 0);
     if (fd < 0) {
         perror("perf_event_open");
         return 1;
     }

     printf("[+] HW Watchpoint installed on %p (fd=%d)\n", 
&watch_target, fd);
     printf("[+] Flooding signals to trigger thread_change_pc() race...\n");

     /* 3. Start signal flooding thread */
     pthread_create(&flooder, NULL, signal_flooder, &main_thread);

     /* 4. Trigger watchpoint writes repeatedly */
     for (int i = 0; i < 1000000; i++) {
         watch_target = i; /* Triggers watchpoint exception & single-step */
     }

     running = 0;
     pthread_join(flooder, NULL);
     close(fd);

     printf("[-] Finished without crash (kernel likely patched).\n");
     return 0;
}

Thanks,
Sridhar

On 27/11/26 2:49 pm, Gautam Menghani wrote:
> Do you also have the reproducer for this issue? Also if this was
> reported by upstream syzkaller, you have to put the Reported-by and
> Closes tags.
>
> Thanks,
> Gautam

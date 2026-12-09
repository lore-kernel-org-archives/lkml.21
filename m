Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831211;
	b=bj4xNqZ9bxwRw4tgf/9Er8RQWudSVLRl/XGBe2y5Es3hv7N2SpOPZ7b1qYpCOLdc3vJ4
	 3ZqrTjGyYcARNILck5mqSRaVcDLR0w1bIFNtLJXpKGdVf5VLmnVhVHAvBFBeI3eLwSlDe
	 +hncJKvR4DVusreYNiOcB+3Lto3WB2HKPMQacvymzlrfPpHtgIwaujJjoujK0ZS6QCf3P
	 LLI6bhYGq7F+YlVyA4wgouUSMlpy97PinUwR1shh0Gv2gat4knxqDV414dFYRoLgtXQS6
	 3TBzS1F3WN9vZIgk6fBSERCu8JhAlct5CtvJtIFda7JDktoqWJQYG6JXB5KLTi+ZTIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831211;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0v5r7/GFSRSNCMr5jb2+2I25mTHd7G31GcJL/qQyERE=;
	b=vxsSWKlaChh7CdSKD6+lHLohpep2aMJ78O0mI2f4ZqZs246UBo7CuqEFdTrVL0XlazSL
	 ssSwYF7ZrmIzOpBNQ0PEfDrqvFebZn53tJjkdzZdVX+ITlNpmtgZSUNobWzGkhcsgZEdE
	 cPXetwWwHKxqrhql6vNuuoxajHGYHKDyIx52UvLMPqOr0iW3Sz1SIDAZ8RhvRcYy4S2Qy
	 LENJP2jAlzjq2QDSSO5qdGxRYterUkwlDvvrEViLpp+coKpMbyUoqT8iL5uKYppB8Z7yM
	 ikPC8GOI8HArqNLi/wBvDmE4mrp0GYoi2MQRBNh/e6GBgs3BtFTP8ZC7qgKY4/hMuyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=d7Gp3hwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.119
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022119.outbound.protection.outlook.com [40.107.193.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8FB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=d7Gp3hwu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZeI8QNpRhSyLWsRaNOSI2NR+5yqCokqIsy3dCLOq6uTEYJ+Ppl2gHlyNabqb4qYrCi+ATa7kUfNMOmUUM/XufjrSq79zc4IFdVu0f5ffYX0jMUnMBav9VOX/mSb+N1UQUVKsBZ125pMyH3wAAXRlnD+YzJRKeSkCZx03CEW1qID1XgvvLb8HpZNGjItRMmGm93k/TNDjSjxLjq/d+ywUnPwjs5Z+cTExU6hfrtHTY253Tf5vPkGI1tmm3yQ/2q3hKhrLZkfvs8M+Wq/rT4a+5Bxmzej24KHsPf7LTqcfxw5P9avKnc2RPmCsV+/Zr3BCUQuRfZTlDkqz2FZ6Zl9ssA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0v5r7/GFSRSNCMr5jb2+2I25mTHd7G31GcJL/qQyERE=;
 b=L2A+PB3ojxTWfZDUblf2UEIMJ6l2K+6huFu0SGVo5D1QwbFZt9lQvT/IVxBVBbocKmoTEcKxZW7NQ0/Hhx6XHbG2zp1s8vPUoVil2yjzUvlF40efYjG9cAzzYfM1uawRoEPaiw4pABO/XrMq/vm0FHj73I3eTooYT0s+NeGlSIgpvas1KcfajEOCK3vACtgwerZ4OoQ5epqHMHKcNAow5zLst5R0FO3yW4iRWaMoxETMb1lEXZRneyeAmmso133+FE/RGgsfHkdn9NmNUY4UA7pA6qtSo+WvRt1Hk6KXad+g8wHV/Lt66LpfLgzOMmXB1kQemm0+l3XJ1QO9lYeCbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0v5r7/GFSRSNCMr5jb2+2I25mTHd7G31GcJL/qQyERE=;
 b=d7Gp3hwuNCpHhn7X/NHB9FcHXjOdp+wHhEfXniMihCme2VIiUqDrFbpF+IcheoXV4bHYgufYPlk5PSxW4jVLCinKYAhaSlC8vsdXPUl1Xk+dfhPT7zHD6fKuhfDzMHA1BphvQrosCdd//unNmjoqO8Xuld9NZe49qjfjaw/OLAb3a0/8N5Icnkh3IKTJJvI6zOU5eCGhkGH8ELQB962hD4uOKfzbyM/RttExFfqWnT3rmnJOqFHTGDIDRCytBtcoSV7OO5NRqXtlfq/AfewZwCMhI1m14oGw1CjFU6ZKKdA8DjajKzL67GEztghfyggGbiq9cZ7vEm2ZfQPK4fLYHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB9783.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:e6::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 15:46:43 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 15:46:43 +0000
Message-ID: <37943e02-7ace-4773-8732-7d5d8811fb41@efficios.com>
Date: Wed, 9 Dec 2026 10:46:41 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the donor
 stops donating
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Peter Zijlstra <peterz@infradead.org>, John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Valentin Schneider <vschneid@redhat.com>,
 Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>,
 Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
 "Paul E. McKenney" <paulmck@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>,
 Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>,
 hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 "zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>,
 "Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
 <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
 <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
Content-Language: en-US
In-Reply-To: <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0106.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:5::9) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB9783:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fbbf1fb-42ab-408e-4019-08df560b9f87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	VsHF7V1jIg/4AfkOkuLcRjsG4WF0ww7C17z+Z0QUShDmGgC0F72SsXvPQ058gJSfmy1Oj5RrDyxBMJRKF58hmQ9EbTv5vZcZ6U7siPIaGJqk0jiK6Yzg+JpsD4Bv8D7nC7VV4AtFMWIg+Q2muuJziga1t7hD8+AvXBRBJs7iJ6m1SuWQ+JQkgMIR6YcChkxOZ83ODyMTKIBjeT+VBKQiNvICRhxAzaLZdjSo63q/8kW1UoVK7aTBVZQeoL6S0CmhllRf3gXKDPiRM3bhG+DvjM1GkO/jg+Lono8rPMF/1zIfKXMIqfToJkFM+cio+XTiqnV5SQDLgYBA6zukGoQMZKSkaOBEB97Qa9BD6Lxx31umGVpuKAY55+SqWw20ENwBGmvV3imupZYgayVoGWvwA7kNMKO/xiUnBaZ86/meStq485kAGyO5lpnTHgF/po7VSx4EEaJeAjT65/RI/RL/uanYW/nFz36FVzvAuTKtYA2XAi6sCI9YPl0Bznv6JQvUqsj3BEoW+1I+X71P8R8s3RnGVrrwGof+IL7lUFdgGH8FYmSHPCHwlGdbQ5SPMpVMArS9AwVPMwFUHihPN7EEXW8HORUEnxc5EarilfjEzQs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q0xEdkFyeUQwRk8zY3JwWk9nZHF6SmFKS2Q5djVRM3lpTjgrRyswYnYvSzRp?=
 =?utf-8?B?UGZtbHdBNnZqOVkvYXRLazBJUGxZckVPWldscXhkY3dQdVlUdnFOQUhIWjV3?=
 =?utf-8?B?ZFhGdklvTTAyTGNNeXdwckFMZVZ6d1BIdnZNeEYzT0xEd1kxTytLUFg5cEZD?=
 =?utf-8?B?aTFiRmJzTmx1MmZwdG1iajZ0VXpVbzd4MkcybFJUTjhya05jSk5kMG9LLzQ0?=
 =?utf-8?B?TWxuTUEzTFptUVlOQVcwb2l5K29kakFOTElmZjlSR1FhRmQ4VW03SjE1QXpx?=
 =?utf-8?B?SkhWeUtWWVBibnRyTkdpWjFBNXYyNWUyNHhrLzlBNlBFWnVKWVp2VWxwMkZI?=
 =?utf-8?B?ckpBaThxREZlREF3N2t3SzFlRHJ2ZkVFbjRCL05CQ1IxRlh4dmRMNkJSVlcv?=
 =?utf-8?B?eVRnckNsMkV3Y2xtNitIaXVDVmw5QmNaSFZEdHNKT1VYYXNvVVU5VTkyK0pW?=
 =?utf-8?B?UFRrNUNIQXhOVFN0V1hhdTZsSnQzR3hlcTl5d0MwWDRIN3pReEY0enpOaDZq?=
 =?utf-8?B?bGo2T1doVitPQUJwU2x3bWdWT0hiT2JsTFFNR3NiSnBmOEFRREFMQkJNcmh4?=
 =?utf-8?B?SzFUWDV3U3hCRkcwRmJFSjZONllSOXoxWG9ia1l5b3REVGZpQk4zY084UlFh?=
 =?utf-8?B?N3IrY2Jac25lQmRwNGw3SWxTQnJrN3NoVGs2RFdTT1MyV2tES1o3cEZ2QUo1?=
 =?utf-8?B?RlAxK2dtbEwvWHJVRVJNWmZ1bzNPaUIwdjcvZ0grQTVmYkYvUkFMbGo4SUxF?=
 =?utf-8?B?MTBnSGtuNVJUTGFOWC9nK2hEUEM2TDA5c29WZFdvMlNJRi9sc0hKbXlJK01O?=
 =?utf-8?B?em1uWHQzK1crN2phVno0RlNwRG5yNVVEYWs0V2FkbG10S3pkaUtXVzFtU2N5?=
 =?utf-8?B?eGQyT09aV0ZsSVhiYnM4UERuejJCbHc0SHh4N2hoUm9MVzVuU0Fvdy9IUVRn?=
 =?utf-8?B?K0REMjc0Z05tSkg1cEs3eVdrUHprQzhnWU1DejliS0VPYzZMWUl2RHJYWlA5?=
 =?utf-8?B?Z0ZmSkVJRGxnNkgvWjRJSnQxbnlnVEZ0ejErRmFiS0JmOHI4V2lIMkNPdUcw?=
 =?utf-8?B?UG1SVzhwSENWZnc3KzY2TWo4OHlvOVZEbG5ZWlBqWThYSnZjcG5BMllVSzY0?=
 =?utf-8?B?dEJ5QlBXcDRSanJLRjdWeGh6WXIrU1ZoSG9ianppUThqaGFGNkdlRC9KajdY?=
 =?utf-8?B?SUx4RmpZZGd0b1ZrZ1MyL2dNdkhEaXUyZ0hwWkhxYlIwRUlsZmh5LzMrc0I2?=
 =?utf-8?B?TTdSeGVMcHEzazZtL1paTWtGMnJFUEc0aG1pc1Fmc1lpN3N6QU10a1ZBL2Ji?=
 =?utf-8?B?aytxR094ZmJIelU3eGRHRS9KeExTcEkrZVl2STJkTHFmTml0blh2d016clg2?=
 =?utf-8?B?V3hUUGRUczhyTWh0dUp0NFU5NDNNeUJmRHR5N1F4NnlCczdpWFVaZkpSYkhE?=
 =?utf-8?B?Nm5zbnRkYU1rU2pTRnJzNW04elRpZ0Q2cS9jU1hhM0lGSGh5OUlEOGhLTk1a?=
 =?utf-8?B?MlNjWkVQS0pzMmQ2dzJuQW1ORWgyK05mUnk4KzBpMlVqNVpueXNDSVRtQ0FS?=
 =?utf-8?B?ajdnNlk4UTZocTlReXR6NXZVZG5DUFg5b0pwMzZZKytobjAwR21jeCt3RlFI?=
 =?utf-8?B?T1VOc2IzTjZDczZ2dExWanBaN2x5L3BFRkJaTmJkNVhCSmlWeURSS3Ayd2Zs?=
 =?utf-8?B?N295ZlJKUUx2NHBpeEhoYVhUNkNRdWZtdlBFUTN3TDZjQU9Ma29VMkJBY2M2?=
 =?utf-8?B?RmpESmRicjR4UmV6eEpZdDhxTElTc1FwMXRFYU1pWldJUGxPQ2doSGsweWMv?=
 =?utf-8?B?VmFmVTl2Nktyd00zTzErRkRRT3dNM2JlUGJmRFhJYXpKZWwzSFE4SjVLanRL?=
 =?utf-8?B?cHExaGtvbTUvT0F1dUd4S3BYYzQwOUxTUEM2M2sxZ2E4VFF6TzVWdC93UTd1?=
 =?utf-8?B?eG5admJGMXh0SjdjTFkvYUNucVZjR3A1Vk5jZUZUdjZLc3dlOWdSckd4Y1Vl?=
 =?utf-8?B?Vld2SFpBM3orNmozME9OalVyYm0xZkZuWnZkUFRKRVQxNVMxa2VkTFNVT3pK?=
 =?utf-8?B?c2dPelN2cjVBZXRyeFN3bzUzREpRS2F0VGtYUEE4TzhKY3NobXNzQnNONGZO?=
 =?utf-8?B?SHpibjdzYVg3NUYrek93WHFyLy9ZaFhQaittS09JbnV4VDR5RTBkMk5PWldH?=
 =?utf-8?B?M2J5K0dlWERCWTFCWExZOHR2ay8xc0ttUkJoWjFpa01kRHlaVHhVQWo3Q3dl?=
 =?utf-8?B?M1VFY1RrNEZ0WC9FQXBjYmZHdVhXSkFGOHVDRTNuSnRjcmVZa3dOUDU0YWlq?=
 =?utf-8?B?M2NNK1AxbEFiNmVzOFVkeVZGS3lRZm5BcEdwYUNCbUVBSnI0QjhuZnltOFMr?=
 =?utf-8?Q?kB6vf9C6q5xdeRHHMp3J0jJsK3taW/SL3LZDQ?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fbbf1fb-42ab-408e-4019-08df560b9f87
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:46:43.1778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ky49YUIwiHgGga5u/c793Q6nuk7JjWEGBhSzZpFgHYup0FP9RCMskERE13Yj4st914nVtRqAVBcY24WZZh+AK8NQVe8Zlaj7P/Jc7Rzrm9E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB9783

On 2026-12-09 09:16, Mathieu Desnoyers wrote:
> Three tasks form a chain on CPU 0. X waits for a mutex that D holds.
> D waits for O's mutex in mutex_lock_killable(). T is a task on CPU 1.
> The signal arrives before CPU 1 picks D.
>
>   CPU 0                                 CPU 1
>   -----                                 -----
>   O runs, in the kernel, preemptible
>   rq->donor == X
>   O->blocked_donor == D
>                                         T: sched_setaffinity(D, CPU 1)
>                                           move_queued_task(D, CPU 1)
>                                         D gets a fatal signal
>                                         D runs and exits
>                                         D is reaped
>   tick: quiescent state
>                                         grace period ends, D is freed
>   mutex_unlock()
>     __mutex_unlock_slowpath()
>       raw_spin_lock_nested(&D->blocked_lock)

A correction to this diagram. D holds the mutex that X waits for, and
unlocks it before it exits. That wakes X on CPU 0, so patch 3
reschedules there, and O schedules before D can be freed.

The use after free also needs a fourth task ahead of X on that mutex,
so that D's unlock does not wake X. I have not checked that case.

The first part of the diagram stands: after the move, O runs with a
blocked_donor that points at a task on another runqueue. I reproduced
that part. Details are in my reply to Peter.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
